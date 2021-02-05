import React from 'react'
import CourseCreatorNav from './CourseCreatorNav'
  
class Publication extends React.Component {
  
  render() {
    const { locale, courseId } = this.props.match.params
    
    return (
        <div className="row">
          <div className="col-md-12">
            <div className="card">
              <div className="card-header">
                <CourseCreatorNav 
                  courseId={courseId} 
                  currentForm={'publication'}
                  locale={locale}
                />
              </div>
              <div className="card-body">
                Publication
              </div>
            </div>
          </div>
        </div>
    )
  }
}
 
export default Publication