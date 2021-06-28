module CoursesHelper

  def course_badge(course)
    if course.for_sale?
      content_tag(:span, t('course_status.for_sale'), class: 'badge bg-success text-white')
    else course.internal?
      content_tag(:span, t('course_status.internal'), class: 'badge badge-primary text-white')
    end
  end

  def package_course?(course)
    course.class.name == 'Course::PackageCourse'
  end

end