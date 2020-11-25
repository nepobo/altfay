class Api::V1::HomeworkSubmissionsController < ApplicationController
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
    homework = User::Homework.assigned_to(current_user)
                             .find params[:homework_id]
    submission = homework.submissions
                         .sent_by_user(current_user)
                         .find params[:id]
    submission.destroy if submission
    render json: { success: true }
  end
  
  def add_files
    homework = User::Homework.assigned_to(current_user)
                             .find params[:homework_id]
    submission = homework.submissions
                         .sent_by_user(current_user)
                         .find params[:id]
    submission.add_files(params[:file_ids]) if params[:file_ids].present?
    render json: { success: true }
  end
       
end
