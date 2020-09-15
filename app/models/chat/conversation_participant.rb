# frozen_string_literal: true

module Chat
  class ConversationParticipant < ApplicationRecord
    belongs_to :conversation, class_name: 'Chat::Conversation', foreign_key: :chat_conversation_id
    belongs_to :participant, class_name: 'User', foreign_key: :user_id

    validates :participant, uniqueness: {
      scope: :conversation,
      message: 'duplicated within conversation scope',
    }
    
    def self.with_unread_messages(user)
      where("user_id = ? AND unread_messages_size > 0", user.id).
      order(unread_messages_size: :desc)        
    end 
    
    def to_param
      id
    end  
  end
end
