class Dashboard::Users::SharedFoldersController < DashboardController
  before_action :find_folder
  
  def show
    base_scope = @folder.files
    base_folders_scope = @folder.children
    if @search && !@search.empty?
      base_scope = base_scope.with_name(@search)
      base_folders_scope = base_folders_scope.with_name(@search)
    end
    @files = base_scope.ordered
    @folders = base_folders_scope.ordered
  end
  
  private 
  
  def find_folder
    @available_folders = User::FileFolder.accessible_for(current_user)
    @folder = @available_folders.find params[:id]
    @search = params[:search]
  end  
  
end