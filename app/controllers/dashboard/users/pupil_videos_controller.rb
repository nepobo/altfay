class Dashboard::Users::PupilVideosController < DashboardController
  before_action :find_video, only: :show
  
  respond_to :html, :json
    
  def index
    base_scope = User::Video.accessible_for(current_user)
    base_scope = base_scope.find_by_tutor(params[:tutor_id]) if params[:tutor_id].present? 
    base_scope = base_scope.find_by_category(params[:video_category_id]) if params[:video_category_id].present?
    base_scope = base_scope.find_by_time_stamp_title(params[:search]) if params[:search].present?
    per_page = params[:per_page].present? ? params[:per_page].to_i : 12
    @tutors = current_user.tutors
    @category = User::VideoCategory.find_by_id params[:video_category_id]
    @categories = [] 
    @categories = User::VideoCategory.
                    accessible_for(current_user, params[:tutor_id]) if params[:tutor_id].present?
    @videos = if @category.present? 
      base_scope.ordered
    else 
      base_scope.ordered.page(params[:page]).per(per_page) 
    end 
  end
  
  def show
    if @time_stamp.present? 
      @video_title = [@video.title, @time_stamp.title].join(". ")
      @url = @time_stamp.url
    else 
      @video_title = @video.user_file&.name || @video.title
      @url = @video.url
    end
    respond_modal_with @video
  end  
  
  private
  
    def find_video
      @video = User::Video.find params[:id] 
      #User::Video.accessible_for(current_user).find params[:id]
      @time_stamp = @video.time_stamps.find_by_id params[:ts] if params.key?(:ts)
    end  
end
