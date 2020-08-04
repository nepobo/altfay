class Dashboard::Users::Conversations::MessageAttachmentsController < DashboardController
  before_action :find_conversation
  
  respond_to :html, :json, :xlsx
  
  def videos
    @videos = current_user.videos.ordered.ready_for_sharing
    respond_modal_with @videos
  end
  
  def documents
    @documents = current_user.documents.ordered.ready_for_sharing
    respond_modal_with @documents
  end    
    
  def add_documents
    chat = Chat::Base.new(user: current_user)
    chat.add_documents_to_conversation(id: params[:conversation_id], 
                                       document_ids: params[:document_ids]) if params[:document_ids]
    redirect_to dashboard_conversation_path(@conversation)
  end
  
  def add_videos
    chat = Chat::Base.new(user: current_user)
    chat.add_videos_to_conversation(id: params[:conversation_id], 
                                    video_ids: params[:video_ids]) if params[:video_ids]
    redirect_to dashboard_conversation_path(@conversation)
  end     
  
  private 
  
  def find_conversation
    @conversation = current_user.chat.find_conversation(id: params[:conversation_id])
  end
end
