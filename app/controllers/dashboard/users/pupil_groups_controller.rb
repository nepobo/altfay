class Dashboard::Users::PupilGroupsController < DashboardController
  before_action :find_groups
  before_action :find_group, only: [:show, :files]
    
  def index
    @groups = @groups.find_by_name(params[:search]) if params.key?(:search)
    @group = @groups.first
  end
  
  def show
  end
  
  def files
    @documents = @group.added_documents
    @videos = @group.added_videos
    @document_categories = @group.document_categories
    @video_categories = @group.video_categories
    @recordings = current_user.all_recordings.select { |r| r[:tutor_id] == @group.owner.id }
  end  
     
  private
    
    def find_groups
      @groups = current_user.tutor_groups.ordered 
    end  
  
    def find_group
      @group = current_user.tutor_groups.find params[:id]
    end 
end
