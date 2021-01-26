import React from 'react'
import Details from './Details'
import Price from './Price'
import Curriculum from './Curriculum'
import { Route, Switch } from 'react-router-dom'

class CourseCreator extends React.Component {
  
  render() {    
    return (
      <div>
        <Switch>
          <Route exact path="/:locale/tutor/courses/:courseId" component={Details} />
          <Route exact path="/:locale/tutor/courses/:courseId/curriculum" component={Curriculum} />
          <Route exact path="/:locale/tutor/courses/:courseId/price" component={Price} />
        </Switch>
      </div>
    )
  }
}

export default CourseCreator