class Chat::ConversationParticipant < ApplicationRecord
  belongs_to :chat_conversation
  belongs_to :user
end
