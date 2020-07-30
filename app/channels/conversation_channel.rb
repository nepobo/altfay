# frozen_string_literal: true

class ConversationChannel < ApplicationCable::Channel
  attr_accessor :conversation, :channel
  
  def subscribed
    @conversation ||= Chat::Conversation.find(params['conversation_id'])
    @channel ||= "conversation_#{@conversation.id}_channel"
    reject if @conversation.blank?
    #@conversation.update_online_status(current_user, true)
    stream_from @channel
  end

  def unsubscribed
    #@conversation.update_online_status(current_user, false)
  end

  def create_conversation_message(data)
    conversation.reload
    #message = conversation.messages.new({ employee_id: current_user.id, body: data['message'], read: conversation.interlocutor_is_online?(current_user) })
    #unless message.save
      ActionCable.server.broadcast(channel,
        success: false,
        action: 'create_message',
        message: data['message'],
        author_id: current_user.id
      )
    
    #end
  end
end
