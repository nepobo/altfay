# frozen_string_literal: true

module Chat
  class Message < ApplicationRecord
    belongs_to :conversation, class_name: 'Chat::Conversation', foreign_key: :chat_conversation_id
    belongs_to :user
    has_many :attachments, class_name: "Chat::MessageAttachment", foreign_key: :chat_message_id
    
    scope :ordered, -> { order("created_at DESC") }
    scope :search_by_body_or_attachment_name, 
      -> (query) { where("lower(body) LIKE ?", "%#{query.try(:downcase)}%") } 
  end
end
