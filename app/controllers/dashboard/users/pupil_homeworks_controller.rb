class Dashboard::Users::PupilHomeworksController < DashboardController
  before_action :find_homeworks
    
  layout 'dashboard/application_nosidebar'  
    
  respond_to :html, :json
  
  def index
    @subjects = @homeworks.map(&:subject)
                          .uniq
                          .compact
                          .sort_by { |sub| sub.title&.strip }
    @homeworks = @homeworks.ordered.page(params[:page]).per(8)
  end
  
  def subject
    @subject = Company::Subject.find_by_id(params[:subject_id])
    @homeworks = @homeworks.for_subject(@subject)
                           .includes(:user)
                           .ordered
                           .page(params[:page])
                           .per(8)
  end  
    
  def show
    @homework = @homeworks.find params[:id]
  end
  
  def change_displaying_status
    session[:homeworks_status] = params[:status]
    redirect_to dashboard_pupil_homeworks_path
  end  
         
  private
    
    def find_homeworks
      @homeworks = User::Homework.assigned_to(current_user)
                                 .includes(:subject)
                                 .distinct
    end  
end