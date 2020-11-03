class Dashboard::Users::SharedFoldersController < DashboardController
  before_action :find_folder
  
  def show
    base_scope = @folder.files
    base_folders_scope = @folder.children
    search = params[:search]
    if search && !search.empty?
      base_scope = base_scope.with_name(search)
      base_folders_scope = base_folders_scope.with_name(search)
    end
    @files = base_scope.ordered
    @folders = base_folders_scope.ordered
  end
  
  private 
  
  def find_folder
    @folder = User::FileFolder.accessible_for(current_user).find params[:id]
  end  
  
end