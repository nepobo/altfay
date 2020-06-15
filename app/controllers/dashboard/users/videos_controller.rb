class Dashboard::Users::VideosController < DashboardController
  before_action :find_video, only: [:edit, :show, :update, :destroy]
  breadcrumb I18n.t("video.videos"), :dashboard_videos_path, except: :index
  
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
    @video_title = @video.title
    @url = @video.url
  end  
  
  def new
    @video = current_user.videos.new
    @file_size_limit = current_user.profile.video_size_limit
    authorize @video
  end
  
  def edit
    @file_size_limit = current_user.profile.video_size_limit
  end
  
  def create
    @video = current_user.videos.new(video_params)
    authorize @video
    if @video.save
      flash[:success] = I18n.t("video.create_video_success")
      redirect_to dashboard_videos_path
    else
      flash.now[:alert] = I18n.t("video.create_video_error")
      render :new
    end    
  end
  
  def update
    authorize @video
    if @video.update_attributes(video_params)
      flash[:success] = I18n.t("video.update_video_success")
      redirect_to dashboard_video_path(@video)
    else
      flash.now[:alert] = I18n.t("video.update_video_error")
      render :edit 
    end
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
    end  

    def video_params
      params.require(:video).permit(:title, :file_orig_name, :is_free, 
                                    :description, :file_url, :file_type, 
                                    :position, :video_category_id)
    end

end
