class Tutor::FilesController < ApplicationController
  before_action :find_file, except: [:index, :sort]
  
  respond_to :html, :json
    
  def index
    authorize User::File, :index?
    base_scope = current_user.files.includes(:content)
    base_folders_scope = current_user.file_folders.not_for_homeworks
    @search = params[:search]
    if @search.present?
      base_scope = base_scope.with_name(@search)
      base_folders_scope = base_folders_scope.with_name(@search)
    else
      base_scope = base_scope.roots
      base_folders_scope = base_folders_scope.roots
    end   
    @files = base_scope.ordered 
    @folders = base_folders_scope.ordered
  end
  
  def edit
    respond_modal_with @file
  end
  
  def update
    authorize @file
    if @file.update_attributes(file_params)
      flash[:success] = I18n.t("file.updated")
    else
      flash[:alert] = I18n.t("file.not_updated")
    end
    respond_modal_with @file, location: redirect_back_url(fallback_url: tutor_files_path)
  end
  
  def destroy
    authorize @file
    
    if @file.can_be_destroyed?
      @used_in_courses = false
      @file.destroy
    else    
      @courses = @file.course_titles.uniq.join(', ')                
      @used_in_courses = true
    end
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
    redirect_back(fallback_location: tutor_files_path)  
  end  
  
  def show_move_dialog
    @folders = current_user.file_folders
    @current_folder_id = params[:source_folder_id]
    respond_modal_with @folders
  end
  
  def move
    unless params[:destination_folder_id].present?
      redirect_back(fallback_location: tutor_files_path) && return 
    end
    if @file.move(from_folder: params[:source_folder_id],
                  to_folder: params[:destination_folder_id])
      flash[:success] = I18n.t("file.moved")
    else 
      flash[:alert] = I18n.t("file.not_moved")
    end
    redirect_back(fallback_location: tutor_files_path)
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
    redirect_back(fallback_location: tutor_files_path)  
  end
  
  def details
    respond_modal_with @file
  end          

  private
  
    def find_file
      @file = current_user.files.find params[:id]
    end  

    def file_params
      params.require(:file).permit(:name, :description)
    end

end
