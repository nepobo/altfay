class Push::NewChatMessageNotification
  include ActionView::Helpers::TextHelper
  include Rails.application.routes.url_helpers
    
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
                       "#")
                  .perform
    else
      true
    end                
  end
end

#conversation_url(@message.conversation)