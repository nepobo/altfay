class Dashboard::Users::PupilGroups::FoldersController < DashboardController
  before_action :find_groups
  before_action :find_group
       
  def show
    @folder = @group.folders.find params[:id]
    @folders = @folder.children.ordered
    @files = @folder.files.ordered 
  end
    
  private
  
  def find_groups
    @groups = current_user.tutor_groups.ordered 
  end 
  
  def find_group
    @group = current_user.tutor_groups.find params[:pupil_group_id]
  end 
end
