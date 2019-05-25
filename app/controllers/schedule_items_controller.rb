class ScheduleItemsController < ApplicationController
  
  def schedule
    @schedule_items = current_user.schedule_items.all
  end 
  
  def index
    @schedule_items = current_user.schedule_items.all
  end  

  private

    def schedule_item_params
      params.require(:schedule_item).permit()
    end

end
