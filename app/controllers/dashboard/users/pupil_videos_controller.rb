class Dashboard::Users::PupilVideosController < DashboardController
  before_action :find_video, only: :show
  breadcrumb I18n.t("video.videos"), :dashboard_pupil_videos_path, except: :index
  
  def index
    base_scope = User::Video.accessible_for(current_user)
    @videos = if params[:search] 
      base_scope.find_by_time_stamp_title(params[:search])
                .page(params[:page])
                .per(10)
    else 
      base_scope.ordered
                .page(params[:page])
                .per(10)
    end
  end
  
  def show
    if @time_stamp.present? 
      @video_title = [@video.title, @time_stamp.title].join(". ")
      @url = @time_stamp.url
    else 
      @video_title = @video.title
      @url = @video.url
    end    
  end  
  
  private
  
    def find_video
      @video = User::Video.accessible_for(current_user).find params[:id]
      @time_stamp = @video.time_stamps.find_by_id params[:ts] if params.key?(:ts)
    end  
end
