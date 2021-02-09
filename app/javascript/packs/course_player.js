import React from 'react'
import ReactDOM from 'react-dom'
import CoursePlayer from '../components/CoursePlayer'
import { BrowserRouter as Router, Route } from 'react-router-dom'

document.addEventListener('DOMContentLoaded', () => {
  const playerContainer = document.getElementById('coursePlayer')
  const course = JSON.parse(playerContainer.dataset.course)
  ReactDOM.render(
    <CoursePlayer course={course} />,
    document.getElementById('coursePlayer'),
  )
})