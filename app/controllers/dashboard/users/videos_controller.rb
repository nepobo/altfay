class Dashboard::Users::VideosController < DashboardController
  before_action :find_video, only: [:edit, :show, :update]
  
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
      @video_title = @video.user_file&.name || @video.title
      @url = @video.url
    end
    respond_modal_with @video
  end  
  
  def edit
    respond_modal_with @video
  end
  
  def update
    authorize @video
    if @video.update_attributes(video_params)
      flash[:success] = I18n.t("file.updated")
    else
      flash[:alert] = I18n.t("file.not_updated")
    end
    respond_modal_with @video, location: redirect_back_url(fallback_url: dashboard_files_path)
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
      params.require(:video).permit(:title, :description)
    end
end
