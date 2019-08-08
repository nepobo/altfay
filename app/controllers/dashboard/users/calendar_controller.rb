class Dashboard::Users::CalendarController < DashboardController
  def index
    @meetings = current_user.accessible_meetings#.upcoming
    @calendar_events = @meetings.flat_map{ |e| e.calendar_events(params.fetch(:start_date, Time.zone.now).to_date) }
  end  
end  
