module Chat
  class Message < ApplicationRecord
    belongs_to :conversation, class_name: 'Chat::Conversation', 
                              foreign_key: :chat_conversation_id
    belongs_to :user
    
    has_many :attachments, class_name: 'Chat::MessageAttachment', 
                           foreign_key: :chat_message_id,
                           dependent: :destroy
    
    after_create :update_unread_messages_counter
    #after_create :send_notifications
    
    scope :ordered, -> { order('created_at DESC') }
    scope :search_by_body_or_attachment_name, 
      -> (query) { where("lower(body) LIKE ?", "%#{query.try(:downcase)}%") } 
      
    def add_attachments(file_ids:)
      return unless file_ids
      files = Storage::File.where(id: file_ids)
      files.each do |file|
        attachments.create(attachment_id: file.id, 
                           attachment_type: file.class.name)
      end
    end   
      
    private
    
    def self.unread_by(user)
      return none unless user
      joins(conversation: :conversation_participants)
      .where("chat_conversation_participants.user_id = ? AND
             chat_messages.user_id != ? AND  
             ( (chat_messages.created_at > 
                chat_conversation_participants.last_visited_at) OR 
                chat_conversation_participants.last_visited_at IS NULL )", 
                user.id, user.id)
      .order("chat_messages.created_at DESC")      
    end  
    
    def update_unread_messages_counter
      conversation.reload
      conversation.conversation_participants.each do |participant|
        next if participant.user_id == self.user_id
        next if participant.online
        participant.increment!(:unread_messages_size)
        NotificationsChannelBroadcast.new(user: participant.participant)
                                     .send_new_unread_message(self)
      end  
    end 
    
    def send_notifications
      Push::NewChatMessageNotification.new(conversation.participants,
                                           self)
                                      .perform     
    end    
  end
end
