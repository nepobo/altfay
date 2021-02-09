import React from 'react'
import ReactPlayer from 'react-player'

class CoursePlayer extends React.Component {
  
  state = {
    currentLection: null
  }
  
  componentDidMount() {
    const lection = this.props.course.sections[0].lections[0]
    this.setState({ currentLection: lection })
  }
  
  playLection = (lection) => {
    this.setState({ currentLection: lection })
  }
    
  render() {   
    const course = this.props.course
    const currentLection = this.state.currentLection
    
    console.log(currentLection)
    
    return (
      <div className="row">
        <div className="col-12 col-sm-6 col-md-9 video-section">
          <div className="player-wrapper">
            { currentLection && 
              <ReactPlayer
                playing
                url={[
                  currentLection.content.url,
                  currentLection.content.dash_url,
                  currentLection.content.hls_url
                ]}
                width='100%'
                height='100%'
              />
            }
          </div>
          
          <div className="row pd-25">
            <div className="col-12">
              <h1>{ course.title }</h1>
              <div className="tx-16">{ course.sub_title }</div>
            </div>
            <hr/>
          </div>
          
          <div className="row pd-25">
            <div className="col-12">
              <div dangerouslySetInnerHTML={{ __html: course.description }}></div>
            </div>
          </div>
        </div>
        
        <div className="col-12 col-sm-6 col-md-3 content-section">
          <div className="sticky-top">
            <div className="bg-secondary pd-20 text-white tx-20">
              Table of contents
            </div>
            <div className="accordion" id="courseSections">
              { course.sections.map(section => (
                <div className="card border-light" key={`section${section.id}`}>
                  <div className="card-header bg-light" id={`sectionHeader${section.id}`}>
                    <button className="btn btn-link btn-block collapsed d-flex justify-content-between text-body tx-16" type="button" data-toggle="collapse" data-target={`#section${section.id}`} aria-expanded="true" aria-controls={`section${section.id}`}>
                      { section.title }
                      <span>
                        <span className="chevron-down">
                          <i className="fas fa-chevron-down"></i>
                        </span>
                        <span className="chevron-up">
                          <i className="fas fa-chevron-up"></i>
                        </span>
                      </span>
                    </button>
                  </div>

                  <div id={`section${section.id}`} className="collapse" aria-labelledby={`sectionHeader${section.id}`} data-parent="#courseSections">
                    <div className="card-body">
                      <div className="row">
                        <div className="col-12 mg-l-10">
                          { section.lections.map(lection => (
                            <a className="mg-b-10 tx-16" key={`lection${lection.id}`} href="#" onClick={(event) => this.playLection(lection)}>
                              <i className="fas fa-play-circle"></i>
                              <span className="mg-l-10">
                                { lection.title }
                              </span>
                            </a>
                          ))}
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>
    )
  }
}

export default CoursePlayer