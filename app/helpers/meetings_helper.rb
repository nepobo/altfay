# frozen_string_literal: true

module MeetingsHelper
  
  def event_time(event)
    stime = event.orig_start_time.present? ? event.orig_start_time : event.start_time
    return "" unless stime
    stime.strftime("%H:%M")
    #I18n.l(stime, format: :short)
  end
  
  def event_link_title(event, user)
    time = "<span class='event-time'>#{event_time(event)}</span> -"
    tutor_name = "(#{event.owner.full_name})"
    edit_icon = ""
    edit_icon = "<i class='fa fa-edit'></i>" if event.can_managed_by?(user)
    [time, event.name, tutor_name, edit_icon].join(" ")
  end
  
  def past_event?(event_date, event_time)
    current_date = Time.current.to_date
    return true if event_date < current_date
    return true if event_date == current_date && (event_time.hour + 1) <= Time.current.hour
    false
  end
  
  def event_name_with_date(event)
    [event.name, l(event.start_time, format: :long)].join(', ')
  end      

end
