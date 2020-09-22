class Dashboard::Users::Groups::VideosController < DashboardController
  before_action :find_groups
  before_action :find_group
       
  def index
    @group_videos = @group.videos.ordered
    @group_categories = @group.video_categories.ordered.arrange
    @categories = current_user.video_categories.ordered.arrange
    @added_categories = @group.video_categories_with_descendants.ordered
  end
  
  def show_categories_list
    @added_categories = @group.video_categories_with_descendants.ordered
    @categories = current_user.video_categories.ordered.arrange
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_group_videos_path(@group) }
    end
  end
  
  def show_videos_list
    @group_videos = @group.added_videos #@group.videos.ordered
    @videos = current_user.videos
                          .includes(:category)
                          .order("user_video_categories.id, 
                                  user_videos.position, 
                                  user_videos.title")
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_group_videos_path(@group) }
    end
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
  
  def destroy_video
    @group.delete_content([params[:id]], 'User::Video')
    redirect_to dashboard_group_videos_path(@group)
  end   
  
  def destroy_video_category
    @group.delete_content([params[:id]], 'User::VideoCategory')
    redirect_to dashboard_group_videos_path(@group)
  end    
    
  private
  
    def find_groups
      @groups = current_user.groups.ordered 
    end 
  
    def find_group
      @group = current_user.groups.find params[:group_id]
    end
end
