class Dashboard::Users::VideosController < DashboardController
  before_action :find_video, only: [:edit, :show, :update, :destroy]
  breadcrumb I18n.t("video.videos"), :dashboard_videos_path, except: :index
  
  def index
    authorize User::Video, :index?
    @videos = if params[:search] 
      current_user.videos
                  .includes(:time_stamps)
                  .ordered
                  .find_by_title(params[:search])
                  .page(params[:page])
                  .per(10)
    else 
      current_user.videos
                  .includes(:time_stamps)
                  .ordered
                  .page(params[:page])
                  .per(10)
    end
  end
  
  def show
  end  
  
  def new
    @video = current_user.videos.new
    authorize @video
  end
  
  def edit  
  end
  
  def create
    @video = current_user.videos.new(video_params)
    authorize @video
    if @video.save
      flash[:success] = I18n.t("video.create_video_success")
      redirect_to dashboard_videos_path
    else
      flash.now[:error] = I18n.t("video.create_video_error")
      render :new
    end    
  end
  
  def update
    authorize @video
    if @video.update_attributes(video_params)
      flash[:success] = I18n.t("video.update_video_success")
      redirect_to dashboard_videos_path
    else
      flash.now[:error] = I18n.t("video.update_video_error")
      render :edit 
    end
  end  
  
  def destroy
    authorize @video
    if @video.destroy
      flash[:success] = I18n.t("video.destroy_video_success")
    else
      flash[:success] = I18n.t("video.destroy_video_error")
    end
    redirect_to dashboard_videos_path
  end          

  private
  
    def find_video
      @video = current_user.videos.find params[:id]
    end  

    def video_params
      params.require(:video).permit(:title, :file_orig_name, :access_level, 
                                    :description, :file_url, :file_size, :file_type)
    end

end
