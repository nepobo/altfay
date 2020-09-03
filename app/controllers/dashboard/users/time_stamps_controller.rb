class Dashboard::Users::TimeStampsController < DashboardController
  before_action :find_video
  before_action :find_time_stamp, only: [:edit, :show, :update, :destroy]
  breadcrumb I18n.t("video.videos"), :dashboard_videos_path
  #breadcrumb -> { User::Video.find_by_id(params[:video_id]).try(:title) }, 
  #           -> { dashboard_video_path(@video) }
  breadcrumb -> { [User::Video.find_by_id(params[:video_id]).try(:title), I18n.t("video.time_stamps.time_stamps")].join(" ") },
             -> { dashboard_video_time_stamps_path(params[:video_id]) } 
  
  layout "dashboard/files"
  
  respond_to :html, :json    
  
  def index
    @time_stamps = @video.time_stamps.not_default.ordered
    #@time_stamps = @time_stamps.find_by_title(params[:search]) if params.key?(:search)
    #@time_stamps = @time_stamps.page(params[:page]).per(10)
    respond_modal_with @time_stamps
  end
  
  def new
    prev_stamp = @video.time_stamps.ordered.last
    @time_stamp = @video.time_stamps.new
    if prev_stamp.present?
      @time_stamp.time_from_min = prev_stamp.time_to_min
      @time_stamp.time_from_sec = prev_stamp.time_to_sec + 1
    end
    respond_modal_with @time_stamp
  end
  
  def edit
    respond_modal_with @time_stamp
  end
  
  def show
    @url = @time_stamp.video.url
    respond_modal_with @time_stamp
  end  
  
  def create
    @time_stamp = @video.time_stamps.new(time_stamp_params)
    if @time_stamp.save
      flash.now[:success] = I18n.t("video.time_stamps.create_success")
    else
      flash.now[:alert] = I18n.t("video.time_stamps.create_error")
    end
    @time_stamps = @video.time_stamps.not_default.ordered
    respond_modal_with @time_stamps  #, location: dashboard_video_time_stamps_path(@video)
  end
  
  def update
    if @time_stamp.update_attributes(time_stamp_params)
      flash.now[:success] = I18n.t("video.time_stamps.update_success")
    else
      flash.now[:alert] = I18n.t("video.time_stamps.update_error")
    end
    @time_stamps = @video.time_stamps.not_default.ordered
    respond_modal_with @time_stamps #, location: dashboard_video_time_stamps_path(@video)
  end  
  
  def destroy
    @time_stamp.destroy
    @time_stamps = @video.time_stamps.not_default.ordered
    respond_modal_with @time_stamps
  end          

  private
  
    def find_video
      @video = current_user.videos.find params[:video_id]
    end
    
    def find_time_stamp
      @time_stamp = @video.time_stamps.find params[:id]
    end  

    def time_stamp_params
      params.require(:time_stamp).permit(:title, :time_from_min, :time_from_sec,
                                         :time_to_min, :time_to_sec)
    end

end
