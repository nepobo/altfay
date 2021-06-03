module Chat
  class MessageAttachment < ApplicationRecord
    belongs_to :message, class_name: 'Chat::Message', 
                         foreign_key: :chat_message_id
                         
    belongs_to :attachment, polymorphic: true   
  end
end
