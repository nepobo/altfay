import React from 'react'
import ReactPlayer from 'react-player'

class CourseViewer extends React.Component {
  
  constructor(props) {
    super(props)
    
    this.state = {
      course: props.course
    }
  }
  
  updateCourse = (updatedCourse) => {
    this.setState({ course: updatedCourse })
  }
  
  render() {   
    const { course } = this.state,
          { locale } = this.props.match.params
    
    console.log(this.props)
    
    return (
      <div className="row">
        <div className="col-md-3 col-sm-4 col-12 card">
          <div className="card-header">
            Table of content
          </div>
          <div className="card-body">
            { course.sections.map(section => (
              <div key={'section' + section.id}>
                <div>
                  { section.title }
                </div>
                <ul>
                  { section.lections.map(lection => (
                    <li key={'lection'+lection.id}>
                      <a href={ Routes.pupil_course_lection_path(course.slug, lection.id, {locale: locale}) }>{ lection.title }</a>
                    </li>
                  ))}
                </ul>
              </div>
            ))}
          </div>
        </div>
        <div className="col-md-9 col-sm-8 col-12">
          <div className="card">
            <div className="card-header">
              { course.title }
            </div>
            <div className="card-body">
              <ReactPlayer url={"#"} />
            </div>
          </div>
        </div>
      </div>
    )
  }
}

export default CourseViewer