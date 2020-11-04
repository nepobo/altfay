class Dashboard::Users::SharedFilesController < DashboardController
  
  def index
    @tutors = current_user.tutors 
    
    if @tutors.size == 1 
      redirect_to tutor_files_dashboard_shared_files_path(tutor_id: @tutors.first.id)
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
  end
  
  def tutor_files
    @tutor = current_user.tutors.where(id: params[:tutor_id]).first
    
    files_scope = User::File.accessible_for(current_user, 
                                            @tutor.id, 
                                            params[:search])
    folders_scope = User::FileFolder.accessible_for(current_user, 
                                                    @tutor.id,
                                                    params[:search])
    #folders_scope = folders_scope.roots unless params[:search].present?
    @files = files_scope.ordered 
    @folders = folders_scope.ordered
  end  
  
end