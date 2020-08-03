class Api::V1::ConversationMessagesController < Api::V1::ApiBaseController
  skip_before_action :authorize
  
  respond_to :json
  
  def index
    chat = Chat::Base.new(user: current_user)
    conversation = chat.find_conversation(id: params[:conversation_id])
    messages = conversation.messages.ordered.page(params[:page]).per(10).reverse
    render json: messages, each_serializer: Chat::MessageSerializer
  end  

end
