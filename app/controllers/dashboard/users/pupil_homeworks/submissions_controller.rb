class Dashboard::Users::PupilHomeworks::SubmissionsController < DashboardController
  #TODO figure out often wrong token cases for these actions and remove it later
  skip_before_action :verify_authenticity_token, only: [:create, :update, :destroy]
  
  before_action :find_homework
  before_action :find_submissions
  before_action :find_submission, only: [:show, 
                                         :edit, 
                                         :update, 
                                         :show_tutor_comment, 
                                         :destroy,
                                         :open_description_modal,
                                         :update_description,
                                         :destroy_attachment]
  
  layout 'dashboard/application_nosidebar'                                    
    
  respond_to :html, :json
  
  def index
    @last_active_submission = @submissions.active
                                          .ordered
                                          .first
  end
  
  def new
    @submission = @homework.submissions.new(user: current_user)
    #authorize @submission
    respond_modal_with @submission
  end
  
  def edit
    respond_modal_with @submission
  end
  
  def show
    respond_modal_with @submission
  end
  
  def show_tutor_comment
    respond_modal_with @submission
  end  
  
  def create
    @submission= @homework.submissions
                          .new(submission_params.merge(user: current_user))
    #authorize @submission
    
    if @submission.save
      flash[:success] = I18n.t("submission.created")
    else
      flash.now[:alert] = I18n.t("submission.not_created")
    end
    respond_modal_with @submission, 
      location: dashboard_pupil_homework_submissions_path(@homework)   
  end
  
  def update
    #authorize @submission
    if @submission.update_attributes(submission_params)
      flash[:success] = I18n.t("submission.updated")
    else
      flash.now[:alert] = I18n.t("submission.not_updated")
    end
    respond_modal_with @submission, 
      location: dashboard_pupil_homework_submissions_path(@homework)
  end  
  
  def destroy
    #authorize @submission
    @submission.destroy
    redirect_to dashboard_pupil_homework_submissions_path(@homework)
  end
  
  def open_description_modal
    respond_modal_with @submission  
  end
  
  def update_description
    @submission.update_attributes(description: params[:description]) if params[:description]
    redirect_to dashboard_pupil_homework_submissions_path(@homework)
  end
  
  def destroy_attachment
    attachment = @submission.submission_attachments.find_by_id params[:attachment_id]
    attachment.destroy
    redirect_to dashboard_pupil_homework_submissions_path(@homework)
  end  
         
  private
  
    def find_homework
      @homework = User::Homework.assigned_to(current_user)
                                .find params[:pupil_homework_id]
    end  
    
    def find_submissions
      @submissions = @homework.submissions
                              .not_empty
                              .includes(submission_attachments: :attachable)
                              .sent_by_user(current_user)
                              .ordered
    end  
  
    def find_submission
      @submission = @submissions.find params[:id]
    end  
    
    def submission_params
      params.require(:submission).permit(:description, 
                                         attachments: [])
    end

end