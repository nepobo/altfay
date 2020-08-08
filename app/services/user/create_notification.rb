require "notifications_channel_broadcast"

class User::CreateNotification 
  
  attr_reader :user, :notificatable
  
  def initialize(user, notificatable)
    @user = user
    @notificatable = notificatable
  end
  
  def perform
    return false unless user && notificatable
    notification = user.notifications.new(notificatable: notificatable)
    if notification.save
      NotificationsChannelBroadcast.new(user: user).send_new_notification(notification)
    end  
  end  
  
end 
