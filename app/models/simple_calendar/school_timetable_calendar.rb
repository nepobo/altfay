class SimpleCalendar::SchoolTimetableCalendar < SimpleCalendar::Calendar
  def week_number
    format = (Date.beginning_of_week == :sunday) ? "%U" : "%W"
    start_date.beginning_of_week.strftime(format).to_i
  end

  def number_of_weeks
    options.fetch(:number_of_weeks, 1)
  end

  def end_week
    week_number + number_of_weeks - 1
  end

  def date_range
    starting = start_date.beginning_of_week
    ending = (starting + (number_of_weeks - 1).weeks).end_of_week

    (starting..ending).to_a
  end
  
  def td_classes_for(day, hour, minutes)
    time = day + hour.to_i.hours + minutes.to_i.minutes 
    td_class = ['day']
    td_class << "wday-#{day.wday.to_s}"
    event = sorted_events.fetch(day, [])
                         .select { |ev| ev.include_time?(time) }
                         .try(:first)
    td_class << 'selected' if event
    td_class << 'first' if event && event.start_time == time
    td_class << 'disabled' if day < Date.current
    td_class << 'hour-end' if minutes.to_i == 45
    td_class
  end
  
  def start_date_s
    date_range.first
  end
  
  def end_date_s
    date_range.last
  end
  
  def url_for_previous_view
    view_context.url_for(@params.merge(start_date_param => date_range.first - 7.day))
  end  
end
