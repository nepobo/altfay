class Dashboard::Users::Homeworks::AttachmentsController < DashboardController
  before_action :find_group
  before_action :find_homework
  
  respond_to :html, :json
  
  def destroy
    @attachment = @homework.attachments.find params[:id]
    @attachment.destroy
    redirect_to dashboard_homework_group_homework_path(@group, @homework)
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
end
