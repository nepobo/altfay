class Market::EventsController < ApplicationController
  skip_before_action :ensure_user_logged_in 
  before_action :init_events, only: :index
  
  layout 'application_fullwidth'

  def index
    @tutors = @all_events.group_by(&:owner)
    @tutor = User.find_by_id params[:tutor_id]
    @events = if @tutor 
      @all_events.select {|e| e.user_id == @tutor.id }
    else 
      @all_events
    end
  end
  
  def show
    @event = Meeting.find_by_uid params[:id]
  end
  
  private 
  
  def init_events
    events = Meeting.upcoming
    start = Time.zone.now
    @all_events = events.flat_map do |e| 
      e.calendar_events(start, start + 2.month)
    end.sort_by { |e| e.start_time } 
  end  
        
end 