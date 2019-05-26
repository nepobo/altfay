class SimpleCalendar::UserScheduleCalendar < SimpleCalendar::Calendar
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
  
  def td_classes_for(day)
    today = Date.current

    td_class = ['day']
    td_class << "wday-#{day.wday.to_s}"
    #td_class << 'today'         if today == day
    #td_class << 'past'          if today > day
    #td_class << 'future'        if today < day
    #td_class << 'start-date'    if day.to_date == start_date.to_date
    #td_class << 'prev-month'    if start_date.month != day.month && day < start_date
    #td_class << 'next-month'    if start_date.month != day.month && day > start_date
    #td_class << 'current-month' if start_date.month == day.month
    #td_class << 'has-events'    if sorted_events.fetch(day, []).any?

    td_class
  end
end
