class Api::V1::ConversationMessagesController < Api::V1::ApiBaseController
  skip_before_action :authorize
  
  respond_to :json
  
  def index
    chat = Chat::Base.new(user: current_user)
    conversation = chat.find_conversation(id: params[:conversation_id])
    base_scope = conversation.messages.ordered
    base_scope = base_scope.search_by_body_or_attachment_name params[:search] if params[:search].present?
    messages = base_scope.page(params[:page]).per(10).reverse
    render json: messages, each_serializer: Chat::MessageSerializer
  end
  
  def unread_conversations
    conversation_participants = Chat::ConversationParticipant.with_unread_messages(user)
  end  

end
