class Notification::Creator 
    
  def initialize(user:, originator:, topic:, source:)
    @user = user
    @source = source
    @originator = originator
    @topic = topic
  end
  
  def perform
    notification = @user.notifications.new(source: @source,
                                           originator: @originator,
                                           topic: @topic)
    if notification.save
      NotificationsChannelBroadcast.new(user: @user)
                                   .send_new_notification(notification)
    end  
  end  
  
end 
