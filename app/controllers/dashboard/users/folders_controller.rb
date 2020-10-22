class Dashboard::Users::FoldersController < DashboardController
  before_action :find_folder, only: [:edit, :show, :update, :destroy]
  
  respond_to :html, :json
  
  def index
  end
  
  def show
    @files = @folder.files.ordered
    @folders = @folder.children.ordered
  end  
  
  def new
    @folder = current_user.file_folders.new
    @parent_folder = current_user
                     .file_folders
                     .find_by_id(params[:parent_id]) if params.key?(:parent_id)
    #authorize @video
    respond_modal_with @folder
  end
  
  def edit
    respond_modal_with @folder
  end
  
  def create
    @folder = current_user.file_folders.new(folder_params)
    #authorize @video
    if @folder.save
      flash[:success] = I18n.t("folder.created")
    else
      flash[:alert] = I18n.t("folder.not_created")
    end
    respond_modal_with @folder, location: redirect_url
  end
  
  def update
    #authorize @video
    if @folder.update_attributes(folder_params)
      flash[:success] = I18n.t("folder.updated")
    else
      flash[:alert] = I18n.t("folder.not_updated")
    end
    respond_modal_with @folder, location: redirect_url
  end  
  
  def destroy
    #authorize @folder
    if @folder.destroy
      flash[:success] = I18n.t("folder.destroyed")
    else
      flash[:alert] = I18n.t("folder.not_destroyed")
    end
    redirect_to redirect_url
  end
  
  def sort 
    params[:folder].each_with_index do |id, index|
      User::FileFolder.where(id: id).update_all(position: index + 1)
    end
    
    head :ok
  end

  private
  
    def find_folder
      @folder = current_user.file_folders.find params[:id]
    end  

    def folder_params
      params.require(:folder).permit(:name, :parent_id)
    end
    
    def redirect_url
      if @folder.parent.present? 
        dashboard_folder_path(@folder.parent)
      else
        dashboard_files_path
      end    
    end  
end
