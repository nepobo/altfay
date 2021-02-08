module CoursesHelper
    
  def course_badge(course)
    if course.for_sale?
      content_tag(:span, t('course_status.for_sale'), class: 'badge bg-success text-white')
    elsif course.internal?
      content_tag(:span, t('course_status.internal'), class: 'badge badge-primary text-white')
    else
      content_tag(:span, t('course_status.draft'), class: 'badge bg-secondary text-white')
    end 
  end    

end  