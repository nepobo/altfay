class Dashboard::Companies::MeetingsController < DashboardController
  before_action :find_meetings
  #before_action :find_subject, only: [:show, :edit, :update, :destroy]
  
  layout 'dashboard/application_nosidebar'
    
  respond_to :html, :json, :xlsx
  
  def index
  end
  
  def show
    @date = params[:date]
    @meeting = current_user.school_meetings.find_by_uid params[:id]
    @recordings = @meeting.recordings
    respond_modal_with @meeting
  end  
         
  private
    
    def find_meetings
      @company = Company.find_by_id params[:company_id]
      authorize @company, :manage? 
      
      base_scope = current_user.school_meetings
      base_scope = base_scope.owned_by([params[:tutor_id]]) if params[:tutor_id].present?
      start = params.fetch(:start_date, Time.zone.now).to_date
      @meetings = base_scope.flat_map{ |m| m.calendar_events(start, start + 2.weeks) }   
    end
end
