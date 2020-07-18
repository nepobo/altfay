class Dashboard::Users::ConversationsController < DashboardController
  layout "dashboard/chat"
  
  before_action :init_chat
  before_action :find_conversation, only: [:edit, :update, :destroy, :show]
  before_action :init_conversations, only: [:index, :show]
  
  respond_to :html, :json, :xlsx
    
  def index
  end
  
  def new
    @conversation = Chat::Conversation.new
    respond_modal_with @conversation
  end
  
  def edit
  end
  
  def show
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
  end
  
  def destroy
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
      @group_conversations = current_user.conversations.mode_group
      @direct_conversations = current_user.conversations.mode_direct
    end  
end
