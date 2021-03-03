import React, { useState } from 'react'
import { Card } from 'react-bootstrap'

const lectionIcon = (lection, currentLection) => {
  if (currentLection.id == lection.id) {
    return (<i className="far fa-pause-circle"></i>)
  } else if (lection.content.is_video) {
    return (<i className="fas fa-play-circle"></i>)
  } else if (lection.content.file_type == 'application/pdf') {
    return (<i className="fas fa-file-pdf"></i>)
  } else {
    return (<i className="fas fa-file"></i>)
  }
}

const CourseSection = (props) => {
  const [open, setOpen] = useState(props.isOpened)
  const { section, course, locale, currentLection } = props
  
  return (
    <Card className="course-section">
      <Card.Header className="d-flex justify-content-between" style={{cursor: 'pointer'}} onClick={() => setOpen(!open)}>
        <div className="section-title">{ section.title }</div>
        { open
          ?
          <svg viewBox="0 0 24 24" width="24" height="24" stroke="currentColor" strokeWidth="2" fill="none" strokeLinecap="round" strokeLinejoin="round" className="css-i6dzq1"><polyline points="18 15 12 9 6 15"></polyline></svg>
          : 
          <svg viewBox="0 0 24 24" width="24" height="24" stroke="currentColor" strokeWidth="2" fill="none" strokeLinecap="round" strokeLinejoin="round" className="css-i6dzq1"><polyline points="6 9 12 15 18 9"></polyline></svg>
        }
      </Card.Header>
      { open && 
        <Card.Body>
          <ul>
            { section.lections.map(lection => (
              <li key={'lection'+lection.id} className={currentLection.id == lection.id ? 'active' : ''}>
                <a href={ Routes.pupil_course_lection_path(course.slug, lection.id, {locale: locale}) } className="d-flex align-items-center">
                  { lectionIcon(lection, currentLection) }
                  <span className="mg-l-5">{ lection.title }</span>
                </a>
              </li>
            ))}
          </ul>
        </Card.Body>
      }
    </Card>
  )
}
  
export default CourseSection