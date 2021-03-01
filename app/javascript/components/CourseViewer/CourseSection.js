import React, { useState } from 'react'
import { Card } from 'react-bootstrap'

const CourseSection = (props) => {
  const [open, setOpen] = useState(false)
  const { section, course, locale } = props

  return (
    <Card>
      <Card.Header>
        <Card.Title>{ section.title }</Card.Title>
      </Card.Header>
      <Card.Body>
        <ul>
          { section.lections.map(lection => (
            <li key={'lection'+lection.id}>
              <a href={ Routes.pupil_course_lection_path(course.slug, lection.id, {locale: locale}) }>{ lection.title }</a>
            </li>
          ))}
        </ul>
      </Card.Body>
    </Card>
  )
}
  
export default CourseSection