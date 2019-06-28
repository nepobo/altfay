class Refinery::PersonalPagesController < ApplicationController
  include ApplicationHelper
  layout "personal_page"
  
  def index
  end  
  
  def contact
  end
  
  def articles
  end
  
  def documents
  end
  
  def schedule
    @schedule_items = find_schedule_items
  end
  
  private 
  
    def find_schedule_items
      start_date = params[:start_date].present? ? 
                    Date.parse(params[:start_date]) :
                    Date.current.beginning_of_week
      end_date = start_date + 7.days               
      personal_page.owner.schedule_items.for_period(start_date, end_date)
    end
end
