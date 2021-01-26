import React from 'react'
import CourseCreatorNav from './CourseCreatorNav'
  
class Details extends React.Component {
  
  render() {
    const { locale, courseId } = this.props.match.params
    
    return (
        <div className="row">
          <div className="col-md-12">
            <div className="card">
              <div className="card-header">
                <CourseCreatorNav 
                  courseId={courseId} 
                  currentForm={'details'}
                  locale={locale}
                />
              </div>
              <div className="card-body">
                Details
              </div>
            </div>
          </div>
        </div>
    )
  }
}
 
export default Details