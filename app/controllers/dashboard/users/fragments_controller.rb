class Dashboard::Users::FragmentsController < DashboardController
  before_action :find_video
  before_action :find_fragment, only: [:edit, :update, :destroy]
  
  def index
    @fragments = current_user.videos.all
  end
  
  def new
    @fragment = @video.fragments.new
  end
  
  def edit
  end
  
  def create
    @fragment = video.fragments.new(fragment_params)
    if @fragment.save
      flash[:success] = I18n.t("video.fragment.create_success")
      redirect_to dashboard_video_fragments_path(@video)
    else
      flash.now[:error] = I18n.t("video.fragment.create_error")
      render :new
    end    
  end
  
  def update
    if @fragment.update_attributes(fragment_params)
      flash[:success] = I18n.t("video.fragment.update_success")
      redirect_to dashboard_video_fragments_path(@video)
    else
      flash.now[:error] = I18n.t("video.fragment.update_error")
      render :edit 
    end
  end  
  
  def destroy
    if @fragment.destroy
      flash[:success] = I18n.t("video.fragment.destroy_success")
    else
      flash[:success] = I18n.t("video.fragment.destroy_error")
    end
    redirect_to dashboard_video_fragments_path(@fragment)
  end          

  private
  
    def find_video
      @video = current_user.videos.find params[:video_id]
    end
    
    def find_fragment
      @fragment = @video.fragments.find params[:id]
    end  

    def fragment_params
      params.require(:fragment).permit(:title, :time_from, :time_to)
    end

end
