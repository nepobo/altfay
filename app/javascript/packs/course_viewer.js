import React from 'react'
import ReactDOM from 'react-dom'
import CourseViewer from '../components/CourseViewer'
import { BrowserRouter as Router, Route } from 'react-router-dom'

document.addEventListener('DOMContentLoaded', () => {
  const viewerContainer = document.getElementById('courseViewer')
  const course = JSON.parse(viewerContainer.dataset.course)
  ReactDOM.render(
    <Router>
      <Route 
        path="/:locale/pupil/courses/:courseSlug/lecture/:lectureId"
        render={(props) => <CourseViewer {...props} course={course} />} 
      />
    </Router>,
    document.getElementById('courseViewer')
  )
})