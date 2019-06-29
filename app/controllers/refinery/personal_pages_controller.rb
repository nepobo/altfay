class Refinery::PersonalPagesController < ApplicationController
  include ApplicationHelper
  layout "personal_page"
  
  before_action :check_page_present
  before_action :check_page_published
  
  def index
  end  
  
  def contact
  end
  
  def articles
  end
  
  def documents
    @documents = personal_page.owner.documents.where(access_level: 0)
  end
  
  def schedule
    @schedule_items = find_schedule_items
  end
  
  private
    def check_page_present
      redirect_to refinery.root_url(subdomain: false) unless personal_page.present?
    end  
  
    def check_page_published
      #allow to page owner view page even it is not published 
      return if current_user == personal_page.owner
      redirect_to refinery.root_url(subdomain: false) unless personal_page.published?
    end  
  
    def find_schedule_items
      start_date = params[:start_date].present? ? 
                    Date.parse(params[:start_date]) :
                    Date.current.beginning_of_week
      end_date = start_date + 7.days               
      personal_page.owner.schedule_items.for_period(start_date, end_date)
    end
end
