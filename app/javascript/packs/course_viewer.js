import React from 'react'
import ReactDOM from 'react-dom'
import CourseViewer from '../components/CourseViewer'
import { BrowserRouter as Router, Route } from 'react-router-dom'

document.addEventListener('DOMContentLoaded', () => {
  const viewerContainer = document.getElementById('courseViewer'),
        course = JSON.parse(viewerContainer.dataset.course),
        trackings = JSON.parse(viewerContainer.dataset.trackings)
  ReactDOM.render(
    <Router>
      <Route 
        path="/:locale/pupil/courses/:courseSlug/lecture/:lectionId"
        render={(props) => <CourseViewer {...props} course={course} trackings={trackings} />} 
      />
    </Router>,
    document.getElementById('courseViewer')
  )
})