class Dashboard::Users::PupilGroups::FilesController < DashboardController
  before_action :find_groups
  before_action :find_group
       
  def index
    @videos = @group.videos.ordered
    @video_categories = @group.video_categories.ordered.arrange
    @documents = @group.documents.ordered
    @document_categories = @group.document_categories.ordered.arrange
    @recordings = current_user.all_recordings.select { |r| r[:tutor_id] == @group.owner.id }
  end
      
  private
  
    def find_groups
      @groups = current_user.tutor_groups.ordered 
    end 
  
    def find_group
      @group = current_user.tutor_groups.find params[:group_id]
    end
end
