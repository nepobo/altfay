import React from 'react'
import Basic from './Basic'
import Price from './Price'
import Curriculum from './Curriculum'
import { Route, Switch } from 'react-router-dom'

class CourseCreator extends React.Component {
  
  
  render() {
    console.log(this.props)
    
    return (
      <div>
        <Switch>
          <Route exact path="/ru/tutor/courses" component={Basic} />
          <Route exact path="/ru/tutor/courses/curriculum" component={Curriculum} />
          <Route exact path="/ru/tutor/courses/price" component={Price} />
        </Switch>
      </div>
    )
  }
}

export default CourseCreator