import React from 'react'
import { client } from '../Client'
import CourseTopMenuPopover from './CourseTopMenuPopover'
import CourseSection from './CourseSection'
import CourseTabs from './CourseTabs'
import VideoPlayer  from './VideoPlayer'
import ContentPdf  from './ContentPdf'
import ContentEmpty  from './ContentEmpty'
import { CircularProgressbar } from 'react-circular-progressbar'

import 'react-circular-progressbar/dist/styles.css'

class CourseViewer extends React.Component {
  
  constructor(props) {
    super(props)
    const lectionId = this.props.match.params.lectionId,
          lection = this.props.course.lections.find(lection => lection.id == lectionId)
    
    this.state = {
      course: props.course,
      trackings: props.trackings,
      lection: lection,
      fullWidth: false,
      progress: this.calculateProgress(props.trackings, props.course.lections),
    }
  }
  
  calculateProgress(trackings, lections) {
    if (lections.length == 0) { return 0 }
    return Math.round(trackings.filter(tr => tr.completed_at !== null).length / lections.length * 100)
  }
  
  updateCourse = (updatedCourse) => {
    this.setState({ course: updatedCourse })
  }
  
  toggleScreenWidth(event) {
    event.preventDefault()
    this.setState({ fullWidth: !this.state.fullWidth })
  }
  
  loadLection = (event, lection) => {
    event.preventDefault()
    const { course, trackings } = this.state,
          locale = this.props.match.params.locale,
          url = Routes.pupil_course_lection_path(course.slug, lection.id, {locale: locale})
    this.setState({ lection: lection }, () => {
      window.history.pushState({}, lection.title, url)
      window.scrollTo(0, 0)
      client.markLectionStarted(course.id, lection.id)
      .then((tracking) => {
        if (tracking.id) {
          this.setState({ trackings: [...this.state.trackings, tracking],
                          progress: this.calculateProgress(trackings, course.lections) })
        }
      })
    })
  }
  
  renderLectionContent() {
    const lection = this.state.lection
    if (!lection.content.id) {
      return (<ContentEmpty />) 
    } else if (lection.content.is_video) {
      return (<VideoPlayer video={lection.content} />)
    } else if (lection.content.file_type == 'application/pdf') {
      return (<ContentPdf lection={lection} />)
    } else if (lection.content.file_type == 'application/vnd.openxmlformats-officedocument.wordprocessingml.document' || lection.content.file_type == "application/msword")  {
      return (<iframe src={`https://docs.google.com/gview?url=${lection.content.url}&embedded=true`} frameBorder="0" width="100%" height="500px"></iframe>)
    } else {
      return (<div>{ window.t('course_viewer.unable_to_render') }</div>)
    }
  }
  
  render() {   
    const { course, lection, fullWidth, trackings, progress } = this.state,
          { locale } = this.props.match.params,
          lectionsSectionClass = fullWidth ? 'd-none lections-section' : 'col-3 d-none d-sm-block lections-section position-fixed',
          courseContentClass = fullWidth ? 'col-12 course-content' : 'col-12 col-md-9 offset-md-3 course-content' 
        
    //console.log(trackings)    
        
    return (
      <div className="row">
        <div className={lectionsSectionClass}>
          <div className="lections-section-header">
            <h4>{ window.t('course_viewer.table_of_content') }</h4>
          </div>
          <div className="lections-section-body">
            { course.sections.map((section, index) => (
              <CourseSection 
                section={section}
                index={index} 
                course={course} 
                locale={locale} 
                currentLection={lection}
                isOpened={section.lections.find(l => l.id == lection.id)}
                loadLection={this.loadLection}
                trackings={trackings}
                key={'section' + section.id} 
              />
            ))}
          </div>
        </div>
        <div className={courseContentClass}>
          <div className="course-content-header d-flex justify-content-between align-items-baseline">
            <a href="#" onClick={this.toggleScreenWidth.bind(this)} className="btn btn-default d-none d-sm-block">
              { fullWidth
                ? 
                <svg viewBox="0 0 24 24" width="24" height="24" stroke="currentColor" strokeWidth="2" fill="none" strokeLinecap="round" strokeLinejoin="round" className="css-i6dzq1"><line x1="3" y1="12" x2="21" y2="12"></line><line x1="3" y1="6" x2="21" y2="6"></line><line x1="3" y1="18" x2="21" y2="18"></line></svg>
                :
                <svg viewBox="0 0 24 24" width="24" height="24" stroke="currentColor" strokeWidth="2" fill="none" strokeLinecap="round" strokeLinejoin="round" className="css-i6dzq1"><polyline points="15 18 9 12 15 6"></polyline></svg>
              }  
            </a>
            <h4 className="ml-3 ml-sm-0">{ course.title }</h4>
            <div>
              <span>
                <CircularProgressbar 
                  value={progress} 
                  text={`${progress}%`}
                  className='course-progress'
                />
              </span>  
              <CourseTopMenuPopover course={course} locale={locale} /> 
            </div>  
          </div>
          <div className="course-content-body">
            { this.renderLectionContent() }
          </div>
          <div className="course-content-footer">
            <div className="row">
              <div className="col-12 course-tabs px-20">
                { course &&
                  <CourseTabs 
                    course={course} 
                    locale={locale}
                    currentLection={lection}
                    fullWidth={fullWidth}
                    loadLection={this.loadLection}
                    trackings={trackings}
                  />
                }
              </div>
            </div>
          </div>
        </div>
      </div>
    )
  }
}

export default CourseViewer