class Dashboard::Users::Homeworks::AttachmentsController < DashboardController
  before_action :find_homework
  
  respond_to :html, :json
  
  def destroy
    @attachment = @homework.attachments.find params[:id]
    @attachment.destroy
    redirect_to dashboard_homework_path(@homework)
  end     
  
  private 
  
  def find_homework
    @homework = current_user.homeworks.find params[:homework_id]
  end
end
