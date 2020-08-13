# frozen_string_literal: true

module Chat
  class Message < ApplicationRecord
    belongs_to :conversation, class_name: 'Chat::Conversation', foreign_key: :chat_conversation_id
    belongs_to :user
    has_many :attachments, class_name: "Chat::MessageAttachment", foreign_key: :chat_message_id
    
    after_create :update_unread_messages_counter
    
    scope :ordered, -> { order("created_at DESC") }
    scope :search_by_body_or_attachment_name, 
      -> (query) { where("lower(body) LIKE ?", "%#{query.try(:downcase)}%") } 
  
    private
    
    def update_unread_messages_counter
      conversation.reload
      conversation.conversation_participants.each do |participant|
        next if participant.user_id == self.user_id
        next if participant.online
        participant.increment!(:unread_messages_size)
      end  
    end    
  end
end
