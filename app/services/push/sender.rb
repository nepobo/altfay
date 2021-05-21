class Push::Sender
    
  def initialize(users, title, message, link = '')
    @users = users
    @title = title
    @message = message
    @link = link
  end

  def perform
    android_reg_ids = @users.pluck(:firebase_id).compact
    
    if android_reg_ids.any?
      Push::AndroidSender.new(android_reg_ids,
                              @title,
                              @message,
                              @link)
                         .perform    
    end  
  end
end
