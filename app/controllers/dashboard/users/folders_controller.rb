class Dashboard::Users::FoldersController < DashboardController
  before_action :find_folder, except: [:index, :new, :create, :sort]
  
  respond_to :html, :json
  
  def index
  end
  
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
  
  def new
    @folder = current_user.file_folders.new
    @parent_folder = current_user
                     .file_folders
                     .find_by_id(params[:parent_id]) if params.key?(:parent_id)
    respond_modal_with @folder
  end
  
  def edit
    respond_modal_with @folder
  end
  
  def create
    @folder = current_user.file_folders.new(folder_params)
    if @folder.save
      flash[:success] = I18n.t("folder.created")
    else
      flash[:alert] = I18n.t("folder.not_created")
    end
    respond_modal_with @folder, location: redirect_url
  end
  
  def update
    if @folder.update_attributes(folder_params)
      flash[:success] = I18n.t("folder.updated")
    else
      flash[:alert] = I18n.t("folder.not_updated")
    end
    respond_modal_with @folder, location: redirect_url
  end  
  
  def destroy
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
  
  def show_copy_dialog
    @folders = current_user.file_folders.exclude_folders([@folder.id])
    respond_modal_with @folders
  end
  
  def copy
    if @folder.copy_to(params[:folder_ids])
      flash[:success] = I18n.t("folder.copied")
    else 
      flash[:alert] = I18n.t("folder.not_copied")
    end
    redirect_back(fallback_location: dashboard_files_path)  
  end  
  
  def show_move_dialog
    @folders = current_user.file_folders.exclude_folders([@folder.id])
    respond_modal_with @folders
  end
  
  def move
    unless params[:destination_folder_id].present?
      redirect_back(fallback_location: dashboard_files_path) && return 
    end
    if @folder.move_to(folder_id: params[:destination_folder_id])
      flash[:success] = I18n.t("folder.moved")
    else 
      flash[:alert] = I18n.t("folder.not_moved")
    end
    redirect_back(fallback_location: dashboard_files_path)
  end
  
  def show_share_dialog
    @groups = current_user.groups.ordered 
    respond_modal_with @groups
  end
  
  def share
    if @folder.share_with(params[:group_ids])
      flash[:success] = I18n.t("folder.shared")
    else 
      flash[:alert] = I18n.t("folder.not_shared")
    end
    redirect_back(fallback_location: dashboard_files_path)  
  end
  
  def details
    respond_modal_with @folder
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
