class Dashboard::Users::FilesController < DashboardController
  before_action :find_file, except: [:index, :sort]
  
  respond_to :html, :json
  
  def index
    authorize User::File, :index?
    base_scope = current_user.files.includes(:owner)
    base_folders_scope = current_user.file_folders
    search = params[:search]
    if search && !search.empty?
      base_scope = base_scope.with_name(search)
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
    #if #@file.discard
    #  flash[:success] = I18n.t("file.destroyed")
    #else
    #  flash[:alert] = I18n.t("file.not_destroyed")
    #end
    @file.destroy
    redirect_back(fallback_location: dashboard_files_path)
  end
  
  def sort 
    params[:file].each_with_index do |id, index|
      User::File.where(id: id).update_all(position: index + 1)
    end
    
    head :ok
  end
  
  def show_copy_dialog
    @folders = current_user.file_folders
    respond_modal_with @folders
  end
  
  def copy
    if @file.copy_to(params[:folder_ids])
      flash[:success] = I18n.t("file.copied")
    else 
      flash[:alert] = I18n.t("file.not_copied")
    end
    redirect_back(fallback_location: dashboard_files_path)  
  end  
  
  def show_move_dialog
    @folders = current_user.file_folders
    @current_folder_id = params[:source_folder_id]
    respond_modal_with @folders
  end
  
  def move
    unless params[:destination_folder_id].present?
      redirect_back(fallback_location: dashboard_files_path) && return 
    end
    if @file.move(from_folder: params[:source_folder_id],
                  to_folder: params[:destination_folder_id])
      flash[:success] = I18n.t("file.moved")
    else 
      flash[:alert] = I18n.t("file.not_moved")
    end
    redirect_back(fallback_location: dashboard_files_path)
  end
  
  def show_share_dialog
    @groups = current_user.groups.ordered 
    respond_modal_with @groups
  end
  
  def share
    if @file.share_with(params[:group_ids])
      flash[:success] = I18n.t("file.shared")
    else 
      flash[:alert] = I18n.t("file.not_shared")
    end
    redirect_back(fallback_location: dashboard_files_path)  
  end
  
  def details
    respond_modal_with @file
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
