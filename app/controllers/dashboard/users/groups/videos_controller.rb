class Dashboard::Users::Groups::VideosController < DashboardController
  before_action :find_group
  breadcrumb I18n.t("group.groups"), :dashboard_groups_path
  breadcrumb -> { User::Group.find_by_id(params[:group_id]).try(:name) }, 
             -> { dashboard_group_path(@group) }
       
  def index
    @videos = @group.videos.ordered.page(params[:page]).per(10)
    @not_added_videos = @group.not_added_owner_videos
    @video_categories = current_user.video_categories.ordered.arrange
  end
  
  def bulk_create
    @group.add_videos(params[:video_ids])
    redirect_to dashboard_group_videos_path(@group)
  end
  
  def bulk_destroy
    @group.delete_videos(params[:video_ids])
    redirect_to dashboard_group_videos_path(@group)
  end    
    
  private
  
    def find_group
      @group = current_user.groups.find params[:group_id]
    end
end
