class Dashboard::Users::Homeworks::SubmissionsController < DashboardController
  before_action :find_homework
  before_action :find_submissions
  before_action :find_submission, only: [:show, :accept, :reject, 
                                         :open_reject_modal, :show_tutor_comment]
    
  respond_to :html, :json
  
  def index
  end
  
  def accept
    @submission.accepted!
    redirect_to dashboard_homework_submissions_path(@homework)
  end
  
  def open_reject_modal
    respond_modal_with @submission  
  end
  
  def reject
    @submission.update_attributes(comment: params[:comment]) if params[:comment]
    @submission.rejected!
    redirect_to dashboard_homework_submissions_path(@homework)
  end
  
  def show
    respond_modal_with @submission
  end
  
  def show_tutor_comment
    respond_modal_with @submission
  end  
         
  private
  
    def find_homework
      @homeworks = current_user.homeworks.ordered
      @homework = @homeworks.find params[:homework_id]
    end  
    
    def find_submissions
      base_scope = @homework.submissions
      base_scope = base_scope.with_status(params[:status]) if params[:status].present?
      @submissions = base_scope.ordered
      @status = params[:status] || ""
    end  
  
    def find_submission
      @submission = @submissions.find params[:id]
    end  
end