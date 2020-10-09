class Dashboard::Users::Homeworks::AttachmentsController < DashboardController
  before_action :find_homework
  
  respond_to :html, :json
  
  def videos
    @videos = current_user.videos.ordered#.ready_for_sharing
    respond_modal_with @videos
  end
  
  def documents
    @documents = current_user.documents.ordered#.ready_for_sharing
    respond_modal_with @documents
  end
    
  def add_documents
    @homework.add_document_attachments(params[:document_ids]) if params[:document_ids]
    redirect_to dashboard_homework_path(@homework)
  end
  
  def add_videos
    @homework.add_video_attachments(params[:video_ids]) if params[:video_ids]
    redirect_to dashboard_homework_path(@homework)
  end
  
  def destroy
    @attachment = @homework.attachments.find params[:id]
    @attachment.destroy
    redirect_to dashboard_homework_path(@homework)
  end     
  
  private 
  
  def find_homework
    @homework = current_user.homeworks.find params[:homework_id]
  end
end
