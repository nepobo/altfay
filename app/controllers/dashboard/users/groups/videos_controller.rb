class Dashboard::Users::Groups::VideosController < DashboardController
  before_action :find_group
  #breadcrumb I18n.t("group.groups"), :dashboard_groups_path
  #breadcrumb -> { User::Group.find_by_id(params[:group_id]).try(:name) }, 
  #           -> { dashboard_group_path(@group) }
       
  def index
    @videos = @group.videos.ordered
    @categories = @group.video_categories.ordered
    @videos_without_categories = @group.owner_videos_without_categories
    @video_categories = current_user.video_categories.ordered.arrange
  end
  
  def bulk_create
    @group.add_video_categories(params[:video_category_ids]) if params[:video_category_ids].present?
    @group.add_videos(params[:video_ids]) if params[:video_ids].present?
    redirect_to dashboard_group_videos_path(@group)
  end
  
  def bulk_destroy
    @group.delete_content(params[:video_category_ids], "User::VideoCategory") if params[:video_category_ids].present?
    @group.delete_content(params[:video_ids], "User::Video") if params[:video_ids].present?
    redirect_to dashboard_group_videos_path(@group)
  end    
    
  private
  
    def find_group
      @group = current_user.groups.find params[:group_id]
    end
end
