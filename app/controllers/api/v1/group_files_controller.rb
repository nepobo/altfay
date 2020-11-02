module Api
  module V1
    class GroupFilesController < ApiBaseController
      skip_before_action :authorize
      
      respond_to :json
      
      def index
        
      end  
      
      def create
        folder_ids = params[:files_folders].select { |f| f.include?("folder") }
                                           .map { |f| f.gsub("folder-", "") }
        file_ids = params[:files_folders].select { |f| !f.include?("folder") }                                   
        group = current_user.groups.find params[:group_id]
        group.add_folders(folder_ids) if folder_ids.any?
        group.add_files(file_ids) if file_ids.any?
        render json: { success: true }
      end        
    end
  end
end
