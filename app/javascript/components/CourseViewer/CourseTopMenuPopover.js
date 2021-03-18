import React from 'react'
import { Button, Overlay, Popover, OverlayTrigger } from 'react-bootstrap'

const popover = (course, locale, preview) => {
  return (
    <Popover id="popover-basic">
      <Popover.Content>
        <a href={ preview ? Routes.tutor_course_path(course.id, {locale: locale}) : Routes.pupil_courses_path({locale: locale}) } className="text-body"><i className="fas fa-arrow-left"></i> { preview ? window.t('course_viewer.back_to_course') : window.t('course_viewer.back_to_courses') }</a>
      </Popover.Content>
    </Popover>
  )
}

const CourseTopMenuPopover = (props) => {
  const { course, locale, preview } = props
  
  return (
    <OverlayTrigger trigger="click" placement="bottom" overlay={popover(course, locale, preview)}>
      <a href="#" className="btn btn-default">
        <svg viewBox="0 0 24 24" width="24" height="24" stroke="currentColor" strokeWidth="2" fill="none" strokeLinecap="round" strokeLinejoin="round" className="css-i6dzq1"><circle cx="12" cy="12" r="1"></circle><circle cx="12" cy="5" r="1"></circle><circle cx="12" cy="19" r="1"></circle></svg>
      </a> 
    </OverlayTrigger>
  )  
}
 
export default CourseTopMenuPopover