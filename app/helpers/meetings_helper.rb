# frozen_string_literal: true

module MeetingsHelper
  
  def event_time(event)
    stime = event.orig_start_time.present? ? event.orig_start_time : event.start_time
    return "" unless stime
    stime.strftime("%H:%M")
  end  

end
