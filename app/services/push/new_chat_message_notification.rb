class Push::NewChatMessageNotification
    
  def initialize(users, message)
    @users = users
    @message = message
  end

  def perform
    Push::Sender.new(@users,
                     'New chat message',
                     @message)
                .perform     
  end
end