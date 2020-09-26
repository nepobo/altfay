json.messages @messages do |message| 
  json.partial! 'api/v1/conversation_messages/message', message: message
end  

json.partial! "api/v1/shared/pagination", collection: @messages