class Dashboard::Users::ScheduleItemsController < DashboardController
  
  def index
    authorize User::ScheduleItem, :index?
    @schedule_items = find_schedule_items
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
  
  def set_lesson_duration
    respond_to do |format|
      if current_user.update_attributes(lesson_duration: params[:duration])
        format.json { render json: {success: true} , status: :ok }
      else
        format.json { render json: {success: false, error_message: t("schedule.update_lesson_duration.error_message")}, status: :unprocessable_entity }
      end
    end
  end
  
  def school_schedule
    send_file(
      "#{Rails.root.to_s}/public/perm81_schedule.xls",
      filename: "Расписание школа 81",
      disposition: "inline",
      type: 'application/vnd.ms-excel'
    )
  end

  private

    def schedule_item_params
      params.fetch(:schedule_item).permit(:hour, :day, :minutes)
    end
    
    def find_schedule_items
      start_date = params[:start_date].present? ? 
                     Date.parse(params[:start_date]) :
                     Date.current.beginning_of_week
      end_date = start_date + 7.days               
      current_user.schedule_items.for_period(start_date, end_date)
    end  
end
