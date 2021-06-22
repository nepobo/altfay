module Chat
  class ConversationParticipant < ApplicationRecord
    include Discard::Model
    
    belongs_to :conversation, 
      class_name: 'Chat::Conversation', 
      foreign_key: :chat_conversation_id
    
    belongs_to :participant, 
      class_name: 'User', 
      foreign_key: :user_id

    validates :participant, uniqueness: {
      scope: :conversation,
      message: 'duplicated within conversation scope',
    }
    
    scope :offline, -> { where(online: false) }
    
    def self.with_unread_messages(user)
      where("user_id = ? AND unread_messages_size > 0", user.id).
      order(unread_messages_size: :desc)        
    end 
  end
end
