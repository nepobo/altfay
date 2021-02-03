import React from 'react'
import { Card, Button } from 'react-bootstrap'
import Swal from 'sweetalert2'
import { client } from '../../Client'
import CourseLectionForm from './CourseLectionForm'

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
      title: 'Are you sure?',
      text: lection.title,
      icon: 'warning',
      showCancelButton: true,
      confirmButtonText: 'Yes!'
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
  
  render() {
    const { lection, courseId, sectionId } = this.props
    const { open } = this.state
    
    return (
      <Card style={{marginBottom: '15px'}}>
        <Card.Header className="d-flex">
          <div>
            <h6 className="d-inline">
              { lection.title }
            </h6>  
            <CourseLectionForm 
              courseId={courseId} 
              sectionId={sectionId}
              lection={lection}
              onUpdateLection={this.props.onUpdateLection}
              mode="edit"  
            />
            <button className="btn btn-xs mg-r-5 btn-white" onClick={event => this.showDeleteLectionConfirmation(event, lection)}>
              <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-trash"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
            </button>
          </div>
          
          <div className="ml-auto">
            <a href="#" className="ml-3 text-body" onClick={this.handleChevronClick}>
              { open 
                ?
                <span><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-chevron-up"><polyline points="18 15 12 9 6 15"></polyline></svg></span>
                :
                <span><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-chevron-down"><polyline points="6 9 12 15 18 9"></polyline></svg></span>
              }  
            </a>
          </div>
        </Card.Header>
        { open &&
          <Card.Body>
          </Card.Body>
        }
      </Card>
    )
  }
  
}  

export default CourseLection