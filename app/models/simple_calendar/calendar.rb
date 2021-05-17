SimpleCalendar::Calendar.class_eval do 

  def url_for_next_view
    view_context.url_for(@params.merge(start_date_param => (date_range.last + 1.day).iso8601, sidebar: false))
  end

  def url_for_previous_view
    view_context.url_for(@params.merge(start_date_param => (date_range.first - 1.day).iso8601, sidebar: false))
  end
  
end  
