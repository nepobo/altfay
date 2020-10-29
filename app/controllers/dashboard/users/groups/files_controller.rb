class Dashboard::Users::Groups::FilesController < DashboardController
  before_action :find_groups
  before_action :find_group
       
  def index
    @group_files = @group.files.ordered
    @group_folders = @group.folders.ordered.arrange
    @folders = current_user.file_folders.ordered.arrange
    @added_folders = @group.folders_with_descendants.ordered
  end
  
  def show_folders_list
    @added_folders = @group.folders_with_descendants.ordered
    @folders = current_user.file_folders.ordered.arrange
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_group_files_path(@group) }
    end
  end
  
  def show_files_list
    @group_files = @group.added_files
    @files = current_user.files.ordered_by_content
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_group_files_path(@group) }
    end
  end    
  
  def bulk_create
    @group.add_folders(params[:folder_ids]) if params[:folder_ids].present?
    @group.add_files(params[:file_ids]) if params[:file_ids].present?
    redirect_to dashboard_group_files_path(@group)
  end
  
  def bulk_destroy
    @group.delete_content(params[:folder_ids], "User::FileFolder") if params[:folder_ids].present?
    @group.delete_content(params[:file_ids], "User::File") if params[:file_ids].present?
    redirect_to dashboard_group_files_path(@group)
  end
  
  def destroy_file
    @group.delete_content([params[:id]], "User::File")
    redirect_to dashboard_group_files_path(@group)
  end   
  
  def destroy_folder
    @group.delete_content([params[:id]], "User::FileFolder")
    redirect_to dashboard_group_files_path(@group)
  end    
    
  private
  
    def find_groups
      @groups = current_user.groups.ordered 
    end 
  
    def find_group
      @group = current_user.groups.find params[:group_id]
    end
end
