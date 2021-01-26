import React from 'react'
import CourseCreatorNav from './CourseCreatorNav'
  
class Curriculum extends React.Component {
  
  render() {
    const { locale, courseId } = this.props.match.params
    
    return (
        <div className="row">
          <div className="col-md-12">
            <div className="card">
              <div className="card-header">
                <CourseCreatorNav 
                  courseId={courseId} 
                  currentForm={'curriculum'}
                  locale={locale}
                />
              </div>
              <div className="card-body">
                Curriculum
              </div>
            </div>
          </div>
        </div>
    )
  }
}
 
export default Curriculum