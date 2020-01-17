# frozen_string_literal: true

module Chat
  class ConversationParticipant < ApplicationRecord
    belongs_to :conversation, class_name: 'Chat::Conversation', foreign_key: :chat_conversation_id
    belongs_to :participant, class_name: 'User'
  end
end
