import React from 'react'
import { Link } from 'react-router-dom'
  
const CourseCreatorHeader = (props) => {
  const { course } = props
  
  return (
    <div className="d-flex align-items-center justify-content-between mg-b-25">
      <h4 className="mg-b-15 mg-lg-b-25">{ course.title }</h4>
      <div className="d-flex">
        <a className="btn btn-sm btn-white d-flex align-items-center" data-modal="true" href="/ru/tutor/folders/new">
          Publish
        </a>
      </div>      
    </div>
  )
}

export default CourseCreatorHeader