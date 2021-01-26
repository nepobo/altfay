import React from 'react'
import ReactDOM from 'react-dom'
import CourseCreator from '../components/CourseCreator'
import { BrowserRouter as Router, Route } from 'react-router-dom'

document.addEventListener('DOMContentLoaded', () => {
  ReactDOM.render(
    <Router>
      <Route path="/:locale/tutor/courses/:courseId" component={CourseCreator} />
    </Router>,
    document.getElementById('courseCreator'),
  )
})