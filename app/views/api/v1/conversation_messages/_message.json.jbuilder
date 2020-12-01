json.extract! message, :id, :body, :created_at, :chat_conversation_id

json.created_date ApplicationController.helpers.distance_of_time_in_words(Time.now, message.created_at)

json.user do
  json.partial! 'api/v1/users/user', user: message.user
end

json.attachments message.attachments do |attachment|
  next if attachment.attachment.blank?
  json.partial! 'api/v1/conversation_messages/attachment', attachment: attachment
end