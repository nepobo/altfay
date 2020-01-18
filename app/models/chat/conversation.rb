# frozen_string_literal: true

module Chat
  class Conversation < ApplicationRecord
    has_many :conversation_participants,
      class_name: 'Chat::ConversationParticipant',
      dependent: :destroy,
      foreign_key: :chat_conversation_id

    has_many :messages,
      class_name: 'Chat::Message',
      dependent: :destroy,
      foreign_key: :chat_conversation_id

    has_many :participants, through: :conversation_participants, class_name: 'User'
  end
end
