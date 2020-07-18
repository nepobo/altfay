# frozen_string_literal: true

module Chat
  class Conversation < ApplicationRecord
    enum convo_mode: [:group, :direct], _prefix: :mode
    
    has_many :conversation_participants,
      class_name: 'Chat::ConversationParticipant',
      dependent: :destroy,
      foreign_key: :chat_conversation_id

    has_many :messages,
      class_name: 'Chat::Message',
      dependent: :destroy,
      foreign_key: :chat_conversation_id

    has_many :participants, through: :conversation_participants, class_name: 'User'
    
    validates :name, presence: true
    
    def to_param
      self.id
    end  
  end
end
