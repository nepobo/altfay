class Dashboard::Companies::Groups::MeetingsController < DashboardController
  before_action -> { authorize(:company_dashboard, :manage?) }
  before_action :find_company
  before_action :find_groups
  before_action :find_group
  #before_action :find_meeting, only: :destroy
  
  def index
  end
  
  def create
    date = Date.parse(schedule_item_params[:day])
    start_time = date + 
                 schedule_item_params[:hour].to_i.hours + 
                 schedule_item_params[:minutes].to_i.minutes
    end_time = start_time + current_user.lesson_duration.minutes
    @schedule_item = current_user.schedule_items.new(start_time: start_time, end_time: end_time)
    authorize @schedule_item
    @schedule_item.save
    @schedule_items = @schedule_item.errors.messages.empty? ? find_schedule_items : []
    respond_to do |format|
      format.js
    end
  end
  
  def destroy
    schedule_item = current_user.schedule_items.find_by_id params[:schedule_item_id]
    @success = schedule_item && schedule_item.destroy
    @schedule_items = @success ? find_schedule_items : []
    respond_to do |format|
      format.js
    end
  end
    
  private
  
  def find_company
    @company = Company.find params[:company_id]
  end  
  
  def find_groups
    @groups = @company.groups.ordered 
  end   
  
  def find_group
    @group = @company.groups.find params[:group_id]
  end
    
  def meeting_params
    params.fetch(:meeting).permit(:hour, :day, :minutes)
  end
end
