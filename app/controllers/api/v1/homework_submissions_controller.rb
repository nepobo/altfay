class Api::V1::HomeworkSubmissionsController < DashboardApiController
  respond_to :json
  
  def index
  end  
  
  def create
    homework = User::Homework.assigned_to(current_user)
                             .find params[:homework_id]
    submission = homework.submissions
                         .create(user: current_user)
    render json: { submission_id: submission.id }
  end
  
  def destroy
    submission = current_user.homework_submissions.find params[:id]   
    submission.destroy if submission
    render json: { success: true }
  end
  
  def add_attachment
    submission = current_user.homework_submissions.find params[:id]                                
    file = Homework::Submission::AddAttachment.new(current_user, 
                                                   submission,
                                                   file_params)
                                              .perform
    render json: { success: file.present?, 
                   file_id: file&.id  }
  end
  
  private
  
  def file_params
    params.require(:file).permit(:title, :file_orig_name, :file_url, 
                                 :file_type, :file_size)
  end
       
end
