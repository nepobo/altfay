module Api
  module V1
    class FilesController < ApiBaseController
      include FoldersHelper
      
      skip_before_action :authorize
      
      respond_to :json
      
      def index
      end
      
      def create
        file = create_file
        render json: { success: file.present?, 
                       file_id: file&.id  }
      end
      
      def destroy_file
        file = User::File.with_file_url(params[:file_url])&.first
        file.destroy if file
        head :ok
      end
      
      def get_file_structure
        @folders = current_user.file_folders.ordered.arrange
        render json: { file_structure: file_structure_json_list(folders: @folders).to_json }
      end    
      
      private
      
      def file_params
        params.require(:file).permit(:title, :file_orig_name, :file_url, 
                                     :file_type, :file_size, :folder_id)
      end
      
      def create_file
        ActiveRecord::Base.transaction do
          content = if file_params[:file_type].include?("video") 
            current_user.videos.new(file_params.except(:folder_id))
          else 
            current_user.documents.new(file_params.except(:folder_id))
          end
          content.save!
          file = current_user.files.create!({content_id: content.id,
                                             content_type: content.class.name})
          folder = current_user.file_folders.find_by_id file_params[:folder_id]
          file.folders << folder unless folder.blank?
          file
        end
      end  
       
    end
  end
end
