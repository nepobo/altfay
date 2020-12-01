class Dashboard::Companies::MeetingsController < DashboardController
  before_action :find_meetings
  #before_action :find_subject, only: [:show, :edit, :update, :destroy]
  
  layout 'dashboard/application_nosidebar'
    
  respond_to :html, :json, :xlsx
  
  def index
  end
         
  private
    
    def find_meetings
      @company = Company.find_by_id params[:company_id]
      authorize @company, :manage? 
      
      base_scope = current_user.school_meetings
      start = params.fetch(:start_date, Time.zone.now).to_date
      @meetings = base_scope.flat_map{ |m| m.calendar_events(start, start + 2.weeks) }   
    end
end
