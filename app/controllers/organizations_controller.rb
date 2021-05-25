class OrganizationsController < ApplicationController
  skip_before_action :ensure_user_logged_in
  before_action :find_company, except: :index
  
  def index
    @companies = Company.show_on_organizations_page
    render layout: 'landing'
  end
  
  def show
  end
  
  def events
    base_meetings_scope = @company.public_meetings
    start = params.fetch(:start_date, Time.zone.now).to_date
    @meetings = base_meetings_scope.flat_map do |m| 
      m.calendar_events(start.beginning_of_month, start.end_of_month)
    end 
  end
  
  def employees
    base_scope = @company.users.ordered
    @search = params[:search]
    @employees = if @search.present?
      base_scope.search_by_full_name(@search).ordered
    else
      base_scope.ordered.page(params[:page] || 1).per(18)
    end
  end    
  
  private 
  
  def find_company
    subdomain = params[:id] || params[:organization_id]
    @company = Company.joins(:page)
                      .where('personal_pages.subdomain = ?', subdomain)
                      .first
  end     
  
end  