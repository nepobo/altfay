class Dashboard::Users::PupilVideosController < DashboardController
  before_action :find_video, only: :show
  breadcrumb I18n.t("video.videos"), :dashboard_pupil_videos_path, except: :index
  
  def index
    render template: "dashboard/shared/error_notification"
    return
    base_scope = User::Video.accessible_for(current_user)
    base_scope = base_scope.find_by_tutor(params[:tutor_id]) if params[:tutor_id].present?
    #category_ids = base_scope.map{|v| [v.category.try(:id)] + (v.category.try(:ancestor_ids) || [])}
    #                         .flatten
    #                         .compact
    #                         .uniq
    category_ids = base_scope.pluck(:video_category_id).compact.uniq
    @categories = User::VideoCategory.where(id: category_ids).ordered.arrange 
    base_scope = base_scope.find_by_category(params[:video_category_id]) if params[:video_category_id].present?
    base_scope = base_scope.find_by_time_stamp_title(params[:search]) if params[:search].present?
    @tutors = current_user.tutors
    @category = User::VideoCategory.find_by_id params[:video_category_id]
    @videos = if @category.present? 
      base_scope.ordered
    else 
      base_scope.ordered.page(params[:page]).per(12) 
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
