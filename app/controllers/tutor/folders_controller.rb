class Tutor::FoldersController < ApplicationController
  before_action :find_folder, except: [:index, :new, :create, :sort]
  
  respond_to :html, :json
  
  def index
  end
  
  def show
    @search = params[:search]
    if @search.present?
      @files = current_user.files.includes(:content).with_name(@search)
      @folders = current_user.file_folders.not_for_homeworks.with_name(@search)
    else  
      @files = @folder.files.ordered
      @folders = @folder.children.ordered
    end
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
    redirect_back(fallback_location: tutor_files_path)  
  end  
  
  def show_move_dialog
    @folders = current_user.file_folders.exclude_folders([@folder.id])
    respond_modal_with @folders
  end
  
  def move
    unless params[:destination_folder_id].present?
      redirect_back(fallback_location: tutor_files_path) && return 
    end
    if @folder.move_to(folder_id: params[:destination_folder_id])
      flash[:success] = I18n.t("folder.moved")
    else 
      flash[:alert] = I18n.t("folder.not_moved")
    end
    redirect_back(fallback_location: tutor_files_path)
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
    redirect_back(fallback_location: tutor_files_path)  
  end
  
  def details
    respond_modal_with @folder
  end
  
  def convert_to_course
    category = Course::Category.first #find_by_slug 'medicine'
    
    ActiveRecord::Base.transaction do 
      course = Course::Entity.new(title: @folder.name,
                                  course_category_id: category&.id,
                                  user_id: current_user.id)
      course.save!
      
      i = 1
      
      @folder.children.ordered.each do |sub_folder|
        #next if sub_folder.children.blank?
        
        section = course.sections.new(title: sub_folder.name)
        section.save!
        
        if sub_folder.children.any?
          sub_folder.children.ordered.each do |sub_sub_folder|
            sub_sub_folder.files.ordered.each do |file|
              lection = section.lections.new(title: "Часть #{i}",
                                             description: file.description,
                                             content_id: file.id,
                                             content_type: 'User::File')
              lection.save! 
              i += 1                               
            end
          end  
        else
          sub_folder.files.ordered.each do |file|
            lection = section.lections.new(title: "Часть #{i}",
                                           description: file.description,
                                           content_id: file.id,
                                           content_type: 'User::File')
            lection.save! 
            i += 1                               
          end
        end  
      end                            
      
      #@folder.groups.each do |group|
      #  course.groups << group
      #end
    end  
    
    redirect_back(fallback_location: tutor_files_path)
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
        tutor_folder_path(@folder.parent)
      else
        tutor_files_path
      end    
    end 
end
