class Dashboard::Companies::ReportsController < DashboardController
  before_action :find_company
  
  layout 'dashboard/application_nosidebar'
    
  def index
  end
  
  def create
    @date_from = Date.civil(params["date_from"]["(1i)"].to_i,
                           params["date_from"]["(2i)"].to_i,
                           params["date_from"]["(3i)"].to_i)
    @date_to = Date.civil(params["date_to"]["(1i)"].to_i,
                         params["date_to"]["(2i)"].to_i,
                         params["date_to"]["(3i)"].to_i)
    @tutor = @company.tutors.find params[:tutor_id]
    #@items = Meeting::Attendee.joins(:meeting)
    #             .where("meetings.user_id = ? AND 
    #                    meeting_attendees.user_id = ? AND
    #                    meeting_attendees.created_at >= ? AND
    #                    meeting_attendees.created_at <= ? ", 
    #                    @tutor.id, @tutor.id, @date_from, @date_to)
    #             .order("meeting_attendees.created_at")
    @meetings = Meeting.owned_by(@tutor)
                 .where("last_session >= ? AND last_session <= ?",
                        @date_from, @date_to)
                 .order(:last_session)        
  end
  
  private
  
  def find_company
    @company = Company.find_by_id params[:company_id]
    authorize @company, :manage? 
  end
       
end
