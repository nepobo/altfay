# frozen_string_literal: true

module Chat
  class Message < ApplicationRecord
    belongs_to :chat_conversation
    belongs_to :user
  end
end
