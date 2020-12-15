class Dashboard::Users::Homeworks::SubmissionsController < DashboardController
  before_action :find_homework
  before_action :find_submissions
  before_action :find_submission, only: [:show, 
                                         :accept, 
                                         :reject, 
                                         :open_reject_modal,
                                         :open_accept_modal,
                                         :show_tutor_comment,
                                         :open_comment_modal,
                                         :update_comment]
                                         
  layout 'dashboard/application_nosidebar'
    
  respond_to :html, :json
  
  def index
    session[:submission_status] = params[:status] || ""
  end
  
  def open_accept_modal
    respond_modal_with @submission  
  end
  
  def accept
    @submission.update_attributes(comment: params[:comment]) if params[:comment]
    @submission.accepted!
    redirect_to dashboard_homework_submissions_path(@homework, status: @status)
  end
  
  def open_reject_modal
    respond_modal_with @submission  
  end
  
  def reject
    @submission.update_attributes(comment: params[:comment]) if params[:comment]
    @submission.rejected!
    redirect_to dashboard_homework_submissions_path(@homework, status: @status)
  end
  
  def show
    respond_modal_with @submission
  end
  
  def show_tutor_comment
    respond_modal_with @submission
  end
  
  def open_comment_modal
    respond_modal_with @submission  
  end
  
  def update_comment
    @submission.update_attributes(comment: params[:comment]) if params[:comment]
    redirect_to dashboard_homework_submissions_path(@homework, status: @status)
  end  
         
  private
  
    def find_homework
      @homework = current_user.homeworks.find params[:homework_id]
    end  
    
    def find_submissions
      #base_scope = @homework.submissions
      #base_scope = base_scope.with_status(params[:status]) if params[:status].present?
      @submissions = @homework.submissions 
      @users = @homework.users_with_submission_status(params[:status])
                        .sort_by { |u| u.full_name }
      @status = session[:submission_status] || ""
    end  
  
    def find_submission
      @submission = @submissions.find params[:id]
    end  
end