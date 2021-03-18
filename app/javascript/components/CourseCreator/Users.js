import React from 'react'
//import CourseCreatorHeader from './CourseCreatorHeader'

class Users extends React.Component {
  
  
  render() {   
    const course = this.props.course
    const { locale } = this.props.match.params
    
    return (
      <div>
        { course.title }
      </div>
    )
  }
}

export default Users