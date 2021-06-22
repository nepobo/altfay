class Push::SendNewChatMessageJob
  include SuckerPunch::Job
  include ActionView::Helpers::TextHelper
  include Rails.application.routes.url_helpers

  def perform(conversation, message)
    users = conversation.offline_participants
                        .exclude_user(message.user)
        
    title = conversation.mode_group? ? 
            conversation.name :
            message.user&.full_name
        
    Push::Sender.new(users,
                     title,
                     strip_tags(message.body),
                     conversation_url(::I18n.locale, message.conversation.id),
                     "chatConversation#{conversation.id}")
                .perform              
  end
end