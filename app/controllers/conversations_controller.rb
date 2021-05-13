class ConversationsController < ApplicationController
  layout 'chat'

  skip_before_action :ensure_user_logged_in, only: :create_direct_conversation
  skip_before_action :verify_authenticity_token, only: :create_direct_conversation
  before_action :find_conversation, only: [:edit, 
                                           :update, 
                                           :destroy, 
                                           :show,
                                           :toggle_favorite,
                                           :open_delete_modal]
  before_action :init_conversations, only: [:index, :show, :destroy, :search]
  skip_before_action :ensure_user_activated?, only: :create_support_conversation
  
  respond_to :html, :json, :xlsx
    
  def index
    redirect_to conversation_path(default_conversation, sidebar: params[:sidebar]) if default_conversation.present? 
  end
  
  def search
    @conversations = @conversations
                     .with_name(search: params[:search],
                                user: current_user) if params[:search].present?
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
    @conversation.reset_unread_messages_size(user: current_user)
    @conversation.set_last_visited_date(user: current_user)                             
    @groups = @conversation.groups.ordered                             
  end                               
  
  def create
    @conversation = current_user.chat.create_conversation(conversation_params)
    if @conversation
      flash[:success] = I18n.t("chat.conversation.create_conversation_success")
    else
      flash[:alert] = I18n.t("chat.conversation.create_conversation_error")
    end
    respond_modal_with @conversation, location: conversation_path(@conversation)
  end
  
  def create_direct_conversation
    unless current_user.present?
      flash[:notice] = t('.need_to_login')
      redirect_back(fallback_location: root_path)
      return
    end  
    
    @conversation = current_user
                    .chat
                    .find_or_create_direct_conversation(user_id: params[:user_id])
    respond_modal_with @conversation, location: conversation_path(@conversation)
  end
  
  def update
    if @conversation.update_attributes(conversation_params)
      flash[:success] = I18n.t("chat.conversation.update_conversation_success")
    else
      flash.now[:alert] = I18n.t("chat.conversation.update_conversation_error")
    end
    respond_modal_with @conversation, location: conversation_path(@conversation)
  end
  
  def open_delete_modal
    respond_modal_with @conversation
  end  
  
  def destroy
    current_user.chat.exit_from_conversation(id: @conversation.id)  
    redirect_to conversations_path(sidebar: true)
  end
  
  def select_contact
    @contacts = current_user.contacts.exclude_user(current_user)
    respond_modal_with @contacts
  end
  
  def create_support_conversation
    @conversation = current_user.chat.find_or_create_support_conversation
    unless @conversation
      flash[:alert] = I18n.t("chat.conversation.create_conversation_error")
      redirect_back(fallback_location: root_path) && return
    end
    redirect_to conversation_path(@conversation)
  end
  
  def toggle_favorite
    participant = @conversation.conversation_participants
                               .where(user_id: current_user.id)
                               .first                           
    participant.update_attributes(favorite: !participant.favorite)
    init_conversations
  end  
  
  private 

  def conversation_params
    params.require(:conversation).permit(:name, :convo_mode)
  end
      
  def find_conversation
    @conversation = current_user.chat.find_conversation(id: params[:id])
    redirect_to(conversations_path) && return unless @conversation
  end
    
  def init_conversations
    @conversations = Chat::Conversation.available_for(current_user)
  end
  
  def default_conversation
    @conversations.joins(:messages)
                  .distinct
                  .first
  end    
end
