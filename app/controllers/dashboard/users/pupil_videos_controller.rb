class Dashboard::Users::PupilVideosController < DashboardController
  before_action :find_video, only: :show
  breadcrumb I18n.t("video.videos"), :dashboard_pupil_videos_path, except: :index
  
  def index
    base_scope = User::Video.accessible_for(current_user)
    base_scope = base_scope.find_by_tutor(params[:tutor_id]) if params[:tutor_id].present?
    @categories = base_scope.map(&:category).compact.uniq
    base_scope = base_scope.find_by_category(params[:video_category_id]) if params[:video_category_id].present?
    base_scope = base_scope.find_by_time_stamp_title(params[:search]) if params[:search].present?
    @videos = base_scope.ordered.page(params[:page]).per(10)
    @tutors = current_user.tutors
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
