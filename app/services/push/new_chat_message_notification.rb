class Push::NewChatMessageNotification
  include ActionView::Helpers::TextHelper  
    
  def initialize(users, message)
    @users = users
    @message = message
  end

  def perform
    conversation = @message.conversation
    
    if conversation.mode_group? 
      Push::Sender.new(@users,
                       conversation.name,
                       strip_tags(@message.body),
                       'https://altfay.com/conversations/2312')
                  .perform
    else
      true
    end                
  end
end