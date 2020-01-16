class Chat::Message < ApplicationRecord
  belongs_to :chat_conversation
  belongs_to :user
end
