# frozen_string_literal: true

class ConversationChannel < ApplicationCable::Channel
  attr_accessor :conversation, :channel, :chat
  
  def subscribed
    reject if current_user.blank?
    @chat ||= Chat::Base.new(user: current_user)
    @conversation ||= @chat.find_conversation(id: params['conversation_id'])
    reject if @conversation.blank?
    @channel ||= "conversation_#{@conversation.id}_channel"
    @conversation.update_online_status_for_user(user: current_user, online: true)
    stream_from @channel
  end

  def unsubscribed
    @conversation.update_online_status_for_user(user: current_user, online: false)
  end

  def create_conversation_message(data)
    conversation.reload
    message = conversation.messages.new({ user_id: current_user.id, 
                                          body: data['message'] })
    if message.save
      message.add_attachments(file_ids: data['attachments'])
      conversation.undiscard_all_participants
      ActionCable.server.broadcast(channel,
        success: true,
        action: 'create_message',
        author_id: current_user.id,
        message: Chat::MessageSerializer.new(message).to_json
      )
    else
      ActionCable.server.broadcast(@channel,
        success: false,
        action: 'create_message',
        errors: I18n.t("chat.conversation.unable_to_create_message"),
        author_id: current_user.id
      )   
    end
  end
  
  def delete_conversation_message(data)
    conversation.reload
    message = conversation.messages.find data['message_id']
    message.destroy
    
    ActionCable.server.broadcast(@channel,
      action: 'delete_message',
      message_id: message.id
    )  
  end  
end
