class Api::V1::FilesController < DashboardApiController
  include FoldersHelper
    
  respond_to :json
  
  def index
  end
  
  def create
    file = User::CreateFile.new(current_user, file_params).perform
    render json: { success: file.present?, 
                   file_id: file&.id,
                   url: file&.url }
  end
  
  def show
    @file = Storage::File.find params[:id]
  end  
  
  def create_conversation_file
    conversation = Chat::Conversation.available_for(current_user)
                                     .find params[:conversation_id]                                   
    file = User::CreateConversationFile.new(current_user, 
                                            conversation,
                                            file_params)
                                       .perform
    render json: { success: file.present?, 
                   file_id: file&.id }
  end
  
  def destroy_file
    file = Storage::File.with_file_url(params[:file_url])&.first
    file.destroy if file
    head :ok
  end
  
  def get_file_structure
    @only_video = params[:only_video] && params[:only_video] == 'true'
    @folders = current_user.folders
                           .not_for_homeworks
                           .ordered
                           .arrange
    @files = @only_video ? current_user.files.videos : current_user.files
    render json: { file_structure: file_structure_json_list(files: @files.roots, 
                                                            folders: @folders,
                                                            only_video: @only_video).to_json }
  end    
  
  private
  
  def file_params
    params.require(:file).permit(:title, :file_orig_name, :file_url, 
                                 :file_type, :file_size, :folder_id)
  end
 
end
