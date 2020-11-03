class Api::V1::GroupFilesController < ApplicationController
  skip_before_action :verify_authenticity_token
  
  respond_to :json
  
  def index
    
  end  
  
  def create
    folder_ids = params[:files_folders].select { |f| f.include?("folder") }
                                       .map { |f| f.gsub("folder-", "").to_i }
    file_ids = params[:files_folders].select { |f| !f.include?("folder") }
                                     .map(&:to_i)    
    group = current_user.groups.find params[:group_id]
    group.add_folders(folder_ids) if folder_ids.any?
    group.add_files(file_ids) if file_ids.any?
    render json: { success: true }
  end        
end
