import React from 'react'
import { Link } from 'react-router-dom'

const courseBadge = (status) => {
  switch (status) {
    case 'draft':
      return <span className="badge bg-secondary text-white mg-l-10" style={{alignSelf: 'baseline'}}>{ window.t('course.draft') }</span>
    case 'internal':
      return <span className="badge bg-primary text-white mg-l-10" style={{alignSelf: 'baseline'}}>{ window.t('course.internal') }</span>
    case 'for_sale':
      return <span className="badge bg-success text-white mg-l-10" style={{alignSelf: 'baseline'}}>{ window.t('course.for_sale') }</span>
    default:
      return null
  }
}
  
const CourseCreatorHeader = (props) => {
  const { course } = props
  
  return (
    <div className="d-flex align-items-center justify-content-between mg-b-40">
      <div className="d-flex">
        <h4>{ course.title }</h4>
        { courseBadge(course.status) }
      </div>
      <div className="d-flex">
        <a className="btn btn-sm btn-white d-flex align-items-center" data-modal="true" href="/ru/tutor/folders/new">
          Preview
        </a>
      </div>      
    </div>
  )
}

export default CourseCreatorHeader