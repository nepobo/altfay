import React from 'react'
import ReactDOM from 'react-dom'
import CourseViewer from './CourseViewer'
import { BrowserRouter as Router, Route } from 'react-router-dom'

document.addEventListener('turbo:load', () => {
   const viewerContainer = document.getElementById('courseViewer')
   
   if (viewerContainer) {
     const course = JSON.parse(viewerContainer.dataset.course),
           trackers = JSON.parse(viewerContainer.dataset.trackers)
  
     alert('turbo loaded')
             
     ReactDOM.render(
       <Router>
         <Route 
           path="/:locale/pupil/courses/:courseSlug/lecture/:lectionId"
           render={(props) => <CourseViewer preview={false} {...props} course={course} trackers={trackers} />} 
         />
         <Route 
           path="/:locale/tutor/courses/:courseSlug/lecture/:lectionId"
           render={(props) => <CourseViewer preview={true} {...props} course={course} trackers={trackers} />} 
         />
       </Router>,
       document.getElementById('courseViewer')
     )       
   }
})