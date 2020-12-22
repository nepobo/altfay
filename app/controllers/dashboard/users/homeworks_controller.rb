class Dashboard::Users::HomeworksController < DashboardController
  before_action :find_homeworks
  before_action :find_homework, only: [:show, :edit, :update, :destroy]
  
  layout "dashboard/application_nosidebar"
    
  respond_to :html, :json
  
  def index
    authorize User::Homework, :index?
    @group = current_user.groups.find_by_id params[:group_id]
    @subject = current_user.company_subjects.find_by_id params[:subject_id]
    @subjects = @homeworks.map(&:subject)
                          .uniq
                          .compact
                          .sort_by { |sub| sub.title&.strip }
    @homeworks = @homeworks.for_group(params[:group_id]) if @group.present?
    @homeworks = @homeworks.for_subject(@subject) if @subject.present?
    #@homeworks = @homeworks.with_title(params[:search]) if params.key?(:search)
    @homeworks = @homeworks.page(params[:page]).per(8)
  end
  
  def new
    @homework = current_user.homeworks.new
    authorize @homework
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