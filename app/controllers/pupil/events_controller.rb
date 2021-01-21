# frozen_string_literal: true

class Pupil::EventsController < ApplicationController
  
  def index
    meetings = current_user.subscription_meetings
    start = params.fetch(:start_date, Time.zone.now).to_date
    @events = meetings.flat_map{ |e| e.calendar_events(start.beginning_of_month, 
                                                       start.end_of_month) 
                               }
    @upcoming_events = if params[:search].present?
      meetings.with_name(params[:search])
              .flat_map{ |m| m.calendar_events(Time.zone.now, 
                                               Time.zone.now + 3.months) 
                       }
    else  
      meetings.flat_map{ |m| m.calendar_events(Time.zone.now, 
                                               Time.zone.now + 2.weeks) 
                       }
    end  
    
    @upcoming_events = @upcoming_events.select do |e| 
      e.start_time && e.start_time >= Time.zone.now
    end.sort_by { |e| e.start_time } 
  end
  
end
