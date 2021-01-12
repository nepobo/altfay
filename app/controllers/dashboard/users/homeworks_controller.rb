class Dashboard::Users::HomeworksController < DashboardController
  before_action :find_group
  before_action :find_homeworks
  before_action :find_homework, only: [:show, 
                                       :edit, 
                                       :update, 
                                       :destroy,
                                       :open_copy_modal,
                                       :copy,
                                       :open_destroy_confirm_modal,
                                       :delete_from_group]
  
  layout "dashboard/application_nosidebar"
    
  respond_to :html, :json
  
  def index
    authorize User::Homework, :index?
  end
  
  def new
    @homework = current_user.homeworks.new
    @meeting = if params[:meeting_id].present? 
      current_user.meetings.find params[:meeting_id] 
    end
    if @meeting
      @homework.meeting_id = @meeting.id
      @homework.title =  I18n.t('homework.default_title', 
                                lesson_name: @meeting.name)
    end  
    authorize @homework
  end
  
  def edit
  end
  
  def show
    begin 
      @meeting_recordings = @homework.meeting&.recordings
    rescue
      @meeting_recordings = []
    end    
  end  
  
  def create
    @homework= current_user.homeworks.new(homework_params)
    authorize @homework
    
    if @homework.save
      flash[:success] = I18n.t("homework.create_homework_success")
      redirect_to dashboard_homework_group_homework_path(@group, @homework)
    else
      flash.now[:alert] = I18n.t("homework.create_homework_error")
      render :new
    end
  end
  
  def update
    authorize @homework
    if @homework.update_attributes(homework_params)
      flash[:success] = I18n.t("homework.update_homework_success")
      redirect_to dashboard_homework_group_homework_path(@group, @homework)
    else
      flash.now[:alert] = I18n.t("homework.update_homework_error")
      render :edit
    end
  end  
  
  def destroy
    authorize @homework
    @homework.destroy
    redirect_to dashboard_homework_group_homeworks_path(@group)
  end
  
  def open_copy_modal
    @groups = current_user.groups.ordered
    respond_modal_with @groups
  end
  
  def copy
    if params[:group_ids].blank?
      redirect_to dashboard_homework_group_homework_path(@group, @homework)
      return    
    end
    
    @groups = current_user.groups.where(id: params[:group_ids])
    if @homework.copy_to(@groups)
      flash[:success] = I18n.t('homework.copy_success')
    else
      flash[:success] = I18n.t('homework.copy_error')
    end
    redirect_back(fallback_location: dashboard_homework_group_homework_path(@group, @homework))
  end
  
  def open_destroy_confirm_modal
    respond_modal_with @homework
  end
  
  def delete_from_group
    @homework.groups.delete(@group)
    redirect_to dashboard_homework_group_homeworks_path(@group)
  end
         
  private
  
    def find_group
      @group = current_user.groups.find params[:homework_group_id]
    end  
    
    def find_homeworks
      @homeworks = current_user.homeworks
                               .for_group(@group)  
                               .includes(:homework_groups, :groups, :subject)
                               .ordered 
    end  
  
    def find_homework
      @homework = current_user.homeworks
                              .for_group(@group)
                              .find params[:id]
    end  

    def homework_params
      params.require(:homework).permit(:title, 
                                       :description, 
                                       :subject_id,
                                       :meeting_id,
                                       group_ids: [])
    end

end