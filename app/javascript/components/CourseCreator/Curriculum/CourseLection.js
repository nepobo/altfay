import React from 'react'
import { Card, Button, Dropdown } from 'react-bootstrap'
import Swal from 'sweetalert2'
import { client } from '../../Client'
import CourseLectionForm from './CourseLectionForm'
import GroupFilesTree from '../../GroupFilesTree'
import LectionLinkForm  from './LectionLinkForm'
import { sortableHandle } from 'react-sortable-hoc'

const DragHandle = sortableHandle(() => (
  <span className="mg-r-10">
    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-list"><line x1="8" y1="6" x2="21" y2="6"></line><line x1="8" y1="12" x2="21" y2="12"></line><line x1="8" y1="18" x2="21" y2="18"></line><line x1="3" y1="6" x2="3" y2="6"></line><line x1="3" y1="12" x2="3" y2="12"></line><line x1="3" y1="18" x2="3" y2="18"></line></svg>
  </span>
))

class CourseLection extends React.Component {
  
  state = {
    open: false
  }
  
  close = () => {
    this.setState({ open: false })
  }
  
  open = () => {
    this.setState({ open: true })
  }
  
  handleChevronClick = () => {
    this.setState({ open: !this.state.open })
  }
  
  showDeleteLectionConfirmation = (event, lection) => {
    event.preventDefault()
    Swal.fire({
      title: window.t('course.delete_lection_confirm'),
      text: lection.title,
      icon: 'warning',
      showCancelButton: true,
      confirmButtonText: window.t('_yes'),
      cancelButtonText: window.t('_no')
    }).then((result) => {
      if (result.value) {
        const { courseId, sectionId } = this.props
        client.deleteCourseLection(courseId, sectionId, lection.id).
        then((result) => {
          this.props.onDeleteLection(sectionId, lection)
        })
      }
    })
  }
  
  deleteResource = (event, resource) => {
    event.preventDefault()
    const { lection, courseId, sectionId } = this.props
    client.deleteCourseLectionResource(courseId, sectionId, lection.id, resource.id)
    .then((lection) => {
      if (lection.id) {
        this.props.onUpdateLection(sectionId, lection)
      }
    })
  }
  
  deleteLink = (event, link) => {
    event.preventDefault()
    const { lection, courseId, sectionId } = this.props
    client.deleteCourseLectionLink(courseId, sectionId, lection.id, link.id)
    .then((lection) => {
      if (lection.id) {
        this.props.onUpdateLection(sectionId, lection)
      }
    })
  }
    
  render() {
    const { lection, courseId, sectionId } = this.props
    const { open } = this.state
        
    const addVideoBtn = (
      <button className="btn btn-xs mg-r-5 btn-white" onClick={() => this.refs.filesSelector.handleOpen()} style={{display: 'inline'}}>
        { lection.content.id 
          ? 
          <span>
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-edit"><path d="M20 14.66V20a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h5.34"></path><polygon points="18 2 22 6 12 16 8 16 8 12 18 2"></polygon></svg>
            &#160;{ window.t('course.change_lection_content') }
          </span>
          : 
          <span>
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-plus"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
            &#160;{ window.t('course.add_lection_content') }
          </span>
        }
      </button>
    )
    
    return (
      <Card style={{marginBottom: '15px'}}>
        <Card.Header className="d-flex">
          <div>
            <DragHandle />
            { lection.content.id && 
              <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-youtube"><path d="M22.54 6.42a2.78 2.78 0 0 0-1.94-2C18.88 4 12 4 12 4s-6.88 0-8.6.46a2.78 2.78 0 0 0-1.94 2A29 29 0 0 0 1 11.75a29 29 0 0 0 .46 5.33A2.78 2.78 0 0 0 3.4 19c1.72.46 8.6.46 8.6.46s6.88 0 8.6-.46a2.78 2.78 0 0 0 1.94-2 29 29 0 0 0 .46-5.25 29 29 0 0 0-.46-5.33z"></path><polygon points="9.75 15.02 15.5 11.75 9.75 8.48 9.75 15.02"></polygon></svg>
            }
            <h6 className="d-inline mg-l-5 mg-r-10">
              { lection.title }
            </h6>  
            <CourseLectionForm 
              courseId={courseId} 
              sectionId={sectionId}
              lection={lection}
              onUpdateLection={this.props.onUpdateLection}
              mode="edit"  
            />
            <button className="btn btn-xs mg-r-5 btn-white" onClick={event => this.showDeleteLectionConfirmation(event, lection)} style={{padding: '3px 7px'}}>
              <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-trash"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
            </button>
          </div>
          
          <div className="ml-auto">
            { !lection.content.id && addVideoBtn }
            
            <a href="#" className="ml-3 text-body" onClick={this.handleChevronClick}>
              { open 
                ?
                <span><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-chevron-up"><polyline points="18 15 12 9 6 15"></polyline></svg></span>
                :
                <span><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-chevron-down"><polyline points="6 9 12 15 18 9"></polyline></svg></span>
              }  
            </a>
            
            <GroupFilesTree 
              ref="filesSelector" 
              target="lection" 
              courseId={courseId}
              sectionId={sectionId}
              lectionId={lection.id}
              onFileAdd={this.props.onUpdateLection}
            />
          </div>
        </Card.Header>
        { open &&
          <Card.Body>
            { lection.content.id &&
              <div className="media">
                <img src={lection.content.image_url} className="mr-3" width="50px" height="auto"/>
                <div className="media-body d-flex">
                  <h6 className="mt-0">{ lection.content.name }</h6>
                  <div className="ml-auto">
                    { addVideoBtn }
                  </div>
                </div>
              </div>
            }
             
            { !lection.content.id &&
              <div className="row">
                <div className="col-12 text-center">
                  { window.t('course.lection_content_hint') }
                </div>
              </div>
            }
            
            { lection.description &&
              <div>
                <hr/>
                <div className="row">
                  <div className="col-12">
                    { lection.description }
                  </div>
                </div>
              </div>  
            }
            { lection.resources.length > 0 &&
              <div>
                <hr/>
                <h6>{ window.t('course.lection_resources') }</h6>
                { lection.resources.map(resource => (
                  <div className="row" key={`resource-${resource.id}`}>
                    <div className="col-12">
                      <div className="d-flex">
                        <div>
                          <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-download"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path><polyline points="7 10 12 15 17 10"></polyline><line x1="12" y1="15" x2="12" y2="3"></line></svg>
                          &#160;{ resource.name }
                        </div>
                        <div className="ml-auto">
                          <button className="btn btn-xs btn-white mg-b-5" onClick={(event) => this.deleteResource(event, resource)} style={{padding: '3px 7px'}}>
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-trash"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                          </button>
                        </div>
                      </div>  
                    </div>
                  </div>
                ))}
              </div>  
            }
            { lection.links.length > 0 &&
              <div>
                <hr/>
                <h6>{ window.t('course.lection_links') }</h6>
                { lection.links.map(link => (
                  <div className="row" key={`link-${link.id}`}>
                    <div className="col-12">
                      <div className="d-flex">
                        <div>
                          <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-external-link"><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"></path><polyline points="15 3 21 3 21 9"></polyline><line x1="10" y1="14" x2="21" y2="3"></line></svg>
                          &#160;<a href={link.url} target="_blank">{ link.name }</a>
                        </div>
                        <div className="ml-auto">
                          <button className="btn btn-xs btn-white mg-b-5" onClick={(event) => this.deleteLink(event, link)} style={{padding: '3px 7px'}}>
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-trash"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                          </button>
                        </div>
                      </div>  
                    </div>
                  </div>
                ))}
              </div>  
            }
            <div>
              <hr/>
              <button className="btn btn-xs btn-white mg-r-5" onClick={() => this.refs.linkForm.open()}>
                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-plus"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                &#160;{ window.t('course.lection_add_link') }
              </button>
              <button className="btn btn-xs btn-white" onClick={() => this.refs.resourcesSelector.handleOpen()}>
                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-plus"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                &#160;{ window.t('course.lection_add_resource') }
              </button>
              <GroupFilesTree 
                ref="resourcesSelector" 
                target="lection_resource" 
                courseId={courseId}
                sectionId={sectionId}
                lectionId={lection.id}
                onFileAdd={this.props.onUpdateLection}
              />
              <LectionLinkForm 
                courseId={courseId} 
                sectionId={sectionId}
                lection={lection}
                onUpdateLection={this.props.onUpdateLection}
                ref="linkForm" 
              />
            </div>
          </Card.Body>
        }
      </Card>
    )
  }
  
}  

export default CourseLection