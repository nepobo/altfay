# frozen_string_literal: true

module Chat
  class Conversation < ApplicationRecord
    has_many :conversation_participants, class_name: 'Chat::ConversationParticipant', dependent: :destroy
    has_many :participants, through: :conversation_participants, class_name: 'User'
  end
end
