# frozen_string_literal: true

class ChatChannel < ApplicationCable::Channel
  def subscribed
    stream_from 'chat_channel'
  end

  def unsubscribed; end

  def speak(data)
    current_user.messages.create!(
      body: data['message'],
      conversation: Chat::Conversation.find(data['conversation_id'])
    )
    # ActionCable.server.broadcast 'chat_channel', message: data['message']
  end
end
