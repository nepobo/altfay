class Dashboard::Users::HomeworksController < DashboardController
  before_action :find_homeworks
  before_action :find_homework, only: [:show, :edit, :update, :destroy]
    
  respond_to :html, :json
  
  def index
    authorize User::Homework, :index?
    @homeworks = @homeworks.for_group(params[:group_id]) if params[:group_id].present?
    @homeworks = @homeworks.with_title(params[:search]) if params.key?(:search)
    @homework = @homeworks.first
  end
  
  def new
    @homework = current_user.homeworks.new
    authorize @homework
    respond_modal_with @homework
  end
  
  def edit
    respond_modal_with @homework
  end
  
  def show
  end  
  
  def create
    @homework= current_user.homeworks.new(homework_params)
    authorize @homework
    
    if @homework.save
      flash[:success] = I18n.t("homework.create_homework_success")
    else
      flash.now[:alert] = I18n.t("homework.create_homework_error")
    end
    respond_modal_with @homework, location: dashboard_homework_path(@homework)
  end
  
  def update
    authorize @homework
    if @homework.update_attributes(homework_params)
      flash[:success] = I18n.t("homework.update_homework_success")
    else
      flash.now[:alert] = I18n.t("homework.update_homework_error")
    end
    respond_modal_with @homework, location: dashboard_homework_path(@homework)
  end  
  
  def destroy
    authorize @homework
    @homework.destroy
    redirect_to dashboard_homeworks_path
  end
         
  private
    
    def find_homeworks
      @homeworks = current_user.homeworks
                               .includes(:homework_groups, :groups)
                               .ordered 
    end  
  
    def find_homework
      @homework = current_user.homeworks.find params[:id]
    end  

    def homework_params
      params.require(:homework).permit(:title, :description, group_ids: [])
    end

end