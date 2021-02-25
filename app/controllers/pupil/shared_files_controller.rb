class Pupil::SharedFilesController < ApplicationController
  
  layout 'application_fullwidth'
    
  def index
    user_tutors = current_user.tutors 
    if user_tutors.size == 1 
      redirect_to tutor_files_pupil_shared_files_path(tutor_id: user_tutors.first.id)
      return
    end
    
    @search = params[:search]
    files_scope = User::File.accessible_for(current_user, 
                                            nil, 
                                            @search)
    folders_scope = User::FileFolder.accessible_for(current_user, 
                                                    nil,
                                                    @search)
    @files = files_scope.ordered
    @folders = folders_scope.ordered
    @tutors = [@files.map(&:owner) + @folders.map(&:owner)].flatten.uniq
  end
  
  def tutor_files
    @tutor = current_user.tutors.where(id: params[:tutor_id]).first
    
    @search = params[:search]
    files_scope = User::File.accessible_for(current_user, 
                                            @tutor.id, 
                                            @search)
    folders_scope = User::FileFolder.accessible_for(current_user, 
                                                     @tutor.id,
                                                     @search)
    @files = files_scope.ordered 
    @folders = folders_scope.ordered
    @folders = @folders.arrange.keys unless @search.present?
  end  
  
end