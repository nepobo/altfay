class User::CreateNotification 
  
  attr_reader :user, :notificatable
  
  def initialize(user, notificatable)
    @user = user
    @notificatable = notificatable
  end
  
  def perform
    return false unless user && notificatable
    notification = user.notifications.new(notificatable: notificatable)
    notification.save
  end  
  
end 
