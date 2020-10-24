class Dashboard::Users::FilesController < DashboardController
  before_action :find_file, only: [:edit, :show, :update, :destroy]
  
  respond_to :html, :json
  
  def index
    authorize User::File, :index?
    base_scope = current_user.files.includes(:owner)
    base_folders_scope = current_user.file_folders
    search = params[:search]
    if search && !search.empty?
      base_scope = base_scope.with_title(search)
      base_folders_scope = base_folders_scope.with_name(search)
    else
      base_scope = base_scope.roots
      base_folders_scope = base_folders_scope.roots
    end   
    @files = base_scope.ordered 
    @folders = base_folders_scope.ordered
  end
  
  def destroy
    authorize @file
    if @file.destroy
      flash[:success] = I18n.t("file.destroyed")
    else
      flash[:alert] = I18n.t("file.not_destroyed")
    end
    redirect_to dashboard_files_path
  end
  
  def sort 
    params[:file].each_with_index do |id, index|
      User::File.where(id: id).update_all(position: index + 1)
    end
    
    head :ok
  end        

  private
  
    def find_file
      @file = current_user.files.find params[:id]
    end  

    def file_params
      params.require(:file).permit(:title, :file_orig_name, :is_free, 
                                    :description, :file_url, :file_type, 
                                    :position, :video_category_id)
    end

end
