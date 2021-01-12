class Dashboard::Users::Homeworks::SubmissionsController < DashboardController
  before_action :find_group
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
    @submission.update_attributes(score: params[:score]) if params[:score]
    @submission.accept!
    @user_submissions = @submissions.where(homework: @homework, 
                                           user: @submission.user)
                                    .includes(submission_attachments: {attachable: :content})
                                    .ordered
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_homework_group_homework_submissions_path(@group, @homework, status: @status) }
    end
  end
  
  def open_reject_modal
    respond_modal_with @submission  
  end
  
  def reject
    @submission.update_attributes(comment: params[:comment]) if params[:comment]
    @submission.reject!
    @user_submissions = @submissions.where(homework: @homework, 
                                           user: @submission.user)
                                    .includes(submission_attachments: {attachable: :content})
                                    .ordered
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_homework_group_homework_submissions_path(@group, @homework, status: @status) }
    end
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
    @submission.update_attributes(score: params[:score]) if params[:score]
    @user_submissions = @submissions.where(homework: @homework, 
                                           user: @submission.user)
                                    .includes(submission_attachments: {attachable: :content})
                                    .ordered
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_homework_group_homework_submissions_path(@group, @homework, status: @status) }
    end 
  end
  
  def user_submissions
    @user_id = params[:user_id]
    @user_submissions = @submissions.where(homework: @homework, 
                                           user_id: params[:user_id])
                                    .includes(submission_attachments: {attachable: :content})
                                    .ordered
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_homework_group_homework_submissions_path(@group, @homework, status: @status) }
    end                                
  end  
  
  def export
    @users = @group.users
                   .includes(:homework_submissions)
                   .ordered
    respond_to do |format|
      format.xlsx {
        response.headers[
          'Content-Disposition'
        ] = "attachment; filename=#{@homework.title}.xlsx"
      }
      format.html { redirect_to dashboard_homework_group_homework_submissions_path(@group, @homework, status: @status) }
    end
  end  
         
  private
    
    def find_group
      @group = current_user.groups.find params[:homework_group_id]
    end  
  
    def find_homework
      @homework = current_user.homeworks
                              .for_group(@group)
                              .find params[:homework_id]
    end  
    
    def find_submissions
      @submissions = @homework.submissions 
      @users = @homework.users_with_submission_status(@group, params[:status])
                        .sort_by { |u| u.full_name }
      @status = session[:submission_status] || ""
    end  
  
    def find_submission
      @submission = @submissions.find params[:id]
    end  
end