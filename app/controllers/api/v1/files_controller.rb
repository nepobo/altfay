module Api
  module V1
    class FilesController < ApiBaseController
      include FoldersHelper
      
      skip_before_action :authorize
      
      respond_to :json
      
      def index
      end
      
      def create
        file = User::CreateFile.new(current_user, file_params).perform
        render json: { success: file.present?, 
                       file_id: file&.id  }
      end
      
      def create_conversation_file
        conversation = Chat::Conversation.available_for(current_user)
                                         .find params[:conversation_id]                                   
        file = User::CreateConversationFile.new(current_user, 
                                                conversation,
                                                file_params)
                                           .perform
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
        @files = current_user.files.roots
        render json: { file_structure: file_structure_json_list(files: @files, folders: @folders).to_json }
      end    
      
      private
      
      def file_params
        params.require(:file).permit(:title, :file_orig_name, :file_url, 
                                     :file_type, :file_size, :folder_id)
      end
       
    end
  end
end
