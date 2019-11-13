class Dashboard::Users::VideoCategoriesController < DashboardController
  before_action :find_category, only: [:edit, :show, :update, :destroy]
  #breadcrumb I18n.t("video_category.video_categories"), :dashboard_video_categories_path
  #breadcrumb -> { User::Video.find_by_id(params[:video_id]).try(:title) }, 
  #           -> { dashboard_video_path(@video) }
  #breadcrumb I18n.t("video.time_stamps.time_stamps"), -> { dashboard_video_time_stamps_path(params[:video_id]) }         
  
  def index
    @categories = current_user.video_categories.ordered.arrange
  end
  
  def new
    @category = current_user.video_categories.new
  end
  
  def edit
  end
  
  def show
  end  
  
  def create
    @category = current_user.video_categories.new(category_params)
    if @category.save
      flash[:success] = I18n.t("video_category.create_success")
      redirect_to dashboard_video_categories_path
    else
      flash.now[:error] = I18n.t("video_category.create_error")
      render :new
    end    
  end
  
  def update
    if @category.update_attributes(category_params)
      flash[:success] = I18n.t("video_category.update_success")
      redirect_to dashboard_video_category_path(@category)
    else
      flash.now[:error] = I18n.t("video_category.update_error")
      render :edit
    end
  end  
  
  def destroy
    if @category.destroy
      flash[:success] = I18n.t("video_category.destroy_success")
    else
      flash[:success] = I18n.t("video_category.destroy_error")
    end
    redirect_to dashboard_video_categories_path(@category)
  end          

  private
  
    def find_category
      @category = current_user.video_categories.find params[:id]
    end
    
    def category_params
      params.require(:video_category).permit(:title, :parent_id)
    end

end
