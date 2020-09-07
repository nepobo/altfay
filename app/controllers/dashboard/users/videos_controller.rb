class Dashboard::Users::VideosController < DashboardController
  before_action :find_video, only: [:edit, :show, :update, :destroy]
  
  respond_to :html, :json
  
  def index
    authorize User::Video, :index?
    base_scope = current_user.videos.left_joins(:category, :owner)
    base_scope = base_scope.find_by_category(params[:video_category_id]) if params[:video_category_id].present?
    base_scope = base_scope.find_by_time_stamp_title(params[:search]) if params[:search].present?
    @category = current_user.video_categories.find_by_id params[:video_category_id]
    @categories = current_user.video_categories
    per_page = params[:per_page].present? ? params[:per_page].to_i : 12
    @search = params[:search]
    @videos = if params[:video_category_id].present? 
      base_scope.ordered
    else 
      base_scope.ordered.page(params[:page]).per(per_page) 
    end  
  end
  
  def show
    @time_stamp = @video.time_stamps.find_by_id params[:ts] if params.key?(:ts)
    if @time_stamp.present? 
      @video_title = [@video.title, @time_stamp.title].join(". ")
      @url = @time_stamp.url
    else 
      @video_title = @video.title
      @url = @video.url
    end
    respond_modal_with @video
  end  
  
  def new
    @video = current_user.videos.new
    @file_size_limit = current_user.profile.video_size_limit
    authorize @video
    session[:video_category_id] = params[:video_category_id]
    respond_modal_with @video
  end
  
  def edit
    session[:video_category_id] = params[:video_category_id]
    respond_modal_with @video
  end
  
  def create
    @video = current_user.videos.new(video_params)
    @file_size_limit = current_user.profile.video_size_limit
    authorize @video
    if @video.save
      flash[:success] = I18n.t("video.create_video_success")
    else
      flash[:alert] = I18n.t("video.create_video_error")
    end
    if request.referer && request.referer.include?("dashboard/videos")
      respond_modal_with @video, location: dashboard_videos_path(video_category_id: session[:video_category_id])
      session.delete(:video_category_id)
      return
    end 
  end
  
  def update
    authorize @video
    if @video.update_attributes(video_params)
      flash[:success] = I18n.t("video.update_video_success")
    else
      flash[:alert] = I18n.t("video.update_video_error")
    end
    respond_modal_with @video, location: dashboard_videos_path(video_category_id: session[:video_category_id])
  end  
  
  def destroy
    authorize @video
    if @video.destroy
      flash[:success] = I18n.t("video.destroy_video_success")
    else
      flash[:alert] = I18n.t("video.destroy_video_error")
    end
    redirect_to dashboard_videos_path
  end
  
  def sort 
    params[:video].each_with_index do |id, index|
      User::Video.where(id: id).update_all(position: index + 1)
    end

    head :ok
  end        

  private
  
    def find_video
      @video = current_user.videos.find params[:id]
      @file_size_limit = current_user.profile.video_size_limit
    end  

    def video_params
      params.require(:video).permit(:title, :file_orig_name, :is_free, 
                                    :description, :file_url, :file_type, 
                                    :position, :video_category_id)
    end

end
