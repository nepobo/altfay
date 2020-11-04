class Dashboard::Users::Conversations::MessageAttachmentsController < DashboardController
  before_action :find_conversation
  
  respond_to :html, :json, :xlsx
  
  def files
    @files = current_user.files.roots
    @folders = current_user.folders.includes(:children).roots
    respond_modal_with @files
  end
    
  def add_files
    chat = Chat::Base.new(user: current_user)
    chat.add_files_to_conversation(id: params[:conversation_id], 
                                   file_ids: params[:file_ids]) if params[:file_ids]
    redirect_to dashboard_conversation_path(@conversation)
  end   
  
  private 
  
  def find_conversation
    @conversation = current_user.chat.find_conversation(id: params[:conversation_id])
  end
end
