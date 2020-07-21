class Dashboard::Users::ConversationsController < DashboardController
  layout "dashboard/chat"
  
  before_action :init_chat
  before_action :find_conversation, only: [:edit, :update, :destroy, :show]
  before_action :init_conversations, only: [:index, :show, :destroy]
  
  respond_to :html, :json, :xlsx
    
  def index
    redirect_to default_conversation_url
  end
  
  def new
    @conversation = Chat::Conversation.new
    respond_modal_with @conversation
  end
  
  def edit
    respond_modal_with @conversation
  end
  
  def show
    @participants = @conversation.participants
                                 .exclude_user(current_user)
                                 .ordered
  end                               
  
  def create
    @conversation = @chat.create_conversation(conversation_params)
    if @conversation
      flash[:success] = I18n.t("chat.conversation.create_conversation_success")
    else
      flash[:alert] = I18n.t("chat.conversation.create_conversation_error")
    end
    respond_modal_with @conversation, location: dashboard_conversations_path
  end
  
  def update
    if @conversation.update_attributes(conversation_params)
      flash[:success] = I18n.t("chat.conversation.update_conversation_success")
    else
      flash.now[:alert] = I18n.t("chat.conversation.update_conversation_error")
    end
    respond_modal_with @conversation, location: dashboard_conversation_path(@conversation)
  end
  
  def destroy
    @conversation.destroy   
    redirect_to default_conversation_url
  end
  
  private 

  def conversation_params
    params.require(:conversation).permit(:name, :convo_mode)
  end
  
  def init_chat
    @chat = Chat::Base.new(owner: current_user)
  end 
    
  def find_conversation
    @conversation = @chat.find_conversation(id: params[:id])
  end
    
  def init_conversations
    @group_conversations = current_user.conversations.mode_group.ordered
    @direct_conversations = current_user.conversations.mode_direct.ordered
  end
  
  def default_conversation_url
    conversation = @group_conversations.first || @direct_conversations.first
    conversation ? dashboard_conversation_path(conversation) : dashboard_conversations_path 
  end    
end
