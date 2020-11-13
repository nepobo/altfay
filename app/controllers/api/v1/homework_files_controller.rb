class Api::V1::HomeworkFilesController < ApplicationController
  skip_before_action :verify_authenticity_token
  
  respond_to :json
  
  def index
  end  
  
  def create
    homework = current_user.homeworks.find params[:homework_id]
    homework.add_files(params[:file_ids]) if params[:file_ids].present?
    render json: { success: true }
  end        
end
