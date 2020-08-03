# frozen_string_literal: true

module Chat
  class Message < ApplicationRecord
    belongs_to :conversation, class_name: 'Chat::Conversation', foreign_key: :chat_conversation_id
    belongs_to :user
    
    scope :ordered, -> { order("created_at DESC") }
  end
end
