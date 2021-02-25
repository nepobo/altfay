class Pupil::SharedFoldersController < ApplicationController
  before_action :find_folder
  
  layout 'application_fullwidth'
    
  def show
    @files = if @search.present? 
      User::File.accessible_for(current_user, nil, @search).ordered
    else  
      @folder.files.ordered
    end
    
    @folders = if @search.present?
      User::FileFolder.accessible_for(current_user, nil, @search).ordered
    else  
      @folder.children.ordered
    end
  end
  
  private 
  
  def find_folder
    @available_folders = User::FileFolder.accessible_for(current_user)
    @folder = @available_folders.find params[:id]
    @search = params[:search]
  end  
  
end