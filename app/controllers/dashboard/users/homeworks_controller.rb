class Dashboard::Users::HomeworksController < DashboardController
  before_action :find_homeworks
  before_action :find_homework, only: [:show, 
                                       :edit, 
                                       :update, 
                                       :destroy,
                                       :open_copy_modal,
                                       :copy]
  
  layout "dashboard/application_nosidebar"
    
  respond_to :html, :json
  
  def index
    authorize User::Homework, :index?
    @groups = current_user.groups.ordered
  end
  
  def group
    @group = current_user.groups.find params[:group_id]
    @homeworks = @homeworks.for_group(@group.id)
                           .ordered                                
  end  
  
  def new
    @homework = current_user.homeworks.new
    authorize @homework
    @group = current_user.groups.find_by_id params[:group_id]
    unless @group
      flash[:alert] = 'Unable to find group'
      redirect_to(dashboard_homeworks_path) && return 
    end  
  end
  
  def edit
  end
  
  def show
  end  
  
  def create
    @homework= current_user.homeworks.new(homework_params)
    authorize @homework
    
    if @homework.save
      flash[:success] = I18n.t("homework.create_homework_success")
      redirect_to dashboard_homework_path(@homework)
    else
      flash.now[:alert] = I18n.t("homework.create_homework_error")
      render :new
    end
  end
  
  def update
    authorize @homework
    if @homework.update_attributes(homework_params)
      flash[:success] = I18n.t("homework.update_homework_success")
      redirect_to dashboard_homework_path(@homework)
    else
      flash.now[:alert] = I18n.t("homework.update_homework_error")
      render :edit
    end
  end  
  
  def destroy
    authorize @homework
    @homework.destroy
    redirect_to dashboard_homeworks_path
  end
  
  def open_copy_modal
    @groups = current_user.groups.ordered
    respond_modal_with @groups
  end
  
  def copy
    redirect_to(dashboard_homework_path(@homework)) && return if params[:group_ids].blank?   
    @groups = current_user.groups.where(id: params[:group_ids])
    if @homework.copy_to(@groups)
      flash[:success] = I18n.t('homework.copy_success')
    else
      flash[:success] = I18n.t('homework.copy_error')
    end
    redirect_back(fallback_location: dashboard_homework_path(@homework))
  end  
         
  private
    
    def find_homeworks
      @homeworks = current_user.homeworks
                               .includes(:homework_groups, :groups, :subject)
                               .ordered 
    end  
  
    def find_homework
      @homework = current_user.homeworks.find params[:id]
    end  

    def homework_params
      params.require(:homework).permit(:title, 
                                       :description, 
                                       :subject_id,
                                       group_ids: [])
    end

end