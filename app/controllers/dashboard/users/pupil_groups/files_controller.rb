class Dashboard::Users::PupilGroups::FilesController < DashboardController
  before_action :find_groups
  before_action :find_group
       
  def index
    @files = @group.files.distinct.ordered
    @folders = @group.folders.distinct.ordered
  end
    
  private
  
  def find_groups
    @groups = current_user.tutor_groups.ordered 
  end 
  
  def find_group
    @group = current_user.tutor_groups.find params[:pupil_group_id]
  end 
end
