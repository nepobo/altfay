class Dashboard::ScheduleItemsController < DashboardController
  
  def index
    start_date = params[:start_date].present? ? 
                   Date.parse(params[:start_date]) :
                   Date.current.beginning_of_week
    end_date = start_date + 7.days               
    @schedule_items = current_user.schedule_items.for_period(start_date, end_date)
  end
  
  def create
    date = Date.parse(schedule_item_params[:day])
    start_time = date + schedule_item_params[:hour].to_i.hours
    end_time = start_time + 1.hour
    @schedule_item = current_user.schedule_items.new(start_time: start_time, end_time: end_time)
    respond_to do |format|
      if @schedule_item.save
        format.json { render json: @schedule_item, status: :created }
      else
        format.json { render json: @schedule_item.errors, status: :unprocessable_entity }
      end
    end
  end
  
  def destroy
    @schedule_item = current_user.schedule_items.find_by_id params[:schedule_item_id]
    respond_to do |format|
      if @schedule_item.destroy
        format.json { render json: @schedule_item, status: :ok }
      else
        format.json { render json: @schedule_item.errors, status: :unprocessable_entity }
      end
    end
  end    

  private

    def schedule_item_params
      params.fetch(:schedule_item).permit(:hour, :day)
    end
end
