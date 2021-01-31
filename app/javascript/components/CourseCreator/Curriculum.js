import React from 'react'
import CourseCreatorNav from './CourseCreatorNav'
import CourseSectionForm from './Curriculum/CourseSectionForm'
  
class Curriculum extends React.Component {
  
  constructor(props) {
    super(props)
    
    this.state = {
      sections: [],
      showNewSectionForm: true
    }
  }
  
  render() {
    const { locale, courseId } = this.props.match.params
    const { showNewSectionForm } = this.state
    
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
                { showNewSectionForm && 
                  <CourseSectionForm />
                }
              </div>
            </div>
          </div>
        </div>
    )
  }
}
 
export default Curriculum