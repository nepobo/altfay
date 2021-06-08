class NotificationsChannelBroadcast
  attr_reader :channel, :user
  
  def initialize(user:)
    @user = user
    @channel = "notifications_#{@user.id}_channel"
  end
    
  def send_new_notification(notification)
    ActionCable.server.broadcast(channel,
      success: true,
      action: 'new_notification',
      notification: ApplicationController.
                    render(partial: 'api/v1/notifications/notification', 
                           locals: {notification: notification})
    )
  end
  
  def send_new_unread_notifications_size
    ActionCable.server.broadcast(channel,
      action: 'update_unread_notifications_size',
      unread_size: user.notifications.unread.size
    )
  end
  
  def send_new_unread_message(message)
    ActionCable.server.broadcast(channel,
      action: 'new_unread_message',
      message: ActionController::Base.
               render(partial: 'api/v1/conversation_messages/message', 
                      locals: {message: message})
    )
  end
  
  def send_transformation_book_generation_success
    ActionCable.server.broadcast(channel,
      action: 'transformation_book_generate_success'
    )
  end
  
  def send_transformation_book_generation_error
    ActionCable.server.broadcast(channel,
      action: 'transformation_book_generate_error'
    )
  end
end
