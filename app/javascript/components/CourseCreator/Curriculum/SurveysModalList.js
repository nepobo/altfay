import React, { useState } from 'react'
import { Modal, Dropdown, Button } from 'react-bootstrap'
import { client } from '../../Client'
import { toastrNotification } from '../../../helpers/Toastr'

export default function SurveysModalList({ courseId, 
                                           sectionId, 
                                           lection, 
                                           surveys,
                                           handleSurveyAdding }) {
  const [show, setShow] = useState(false)
  const [submitting, setSubmitting] = useState(false)
  const [surveyId, setSurveyId] = useState(null)

  const handleClose = () => setShow(false)
  const handleShow = () => setShow(true)
  
  function selectSurvey(ev) {
    setSurveyId(ev.target.value)
  }
  
  function addSurveyToLection() {
    setSubmitting(true)
    client.addCourseLectionSurvey(courseId, sectionId, lection.id, surveyId)
    .then(lection => {
      setSubmitting(false)
      if (lection.id) {
        handleClose()
        handleSurveyAdding(sectionId, lection)
      } else {
        toastrNotification({ type: 'error', title: 'Unable to attach a survey' })
      }
    })
  }

  return (
    <>      
      <Dropdown.Item as="button" onClick={handleShow}>{ window.t('course.survey') }</Dropdown.Item>

      <Modal show={show} onHide={handleClose}>
        <Modal.Header closeButton>
          <Modal.Title>{ window.t('course.select_survey') }</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          { surveys.map(survey => {
            return (
              <div key={survey.id} className="form-check mg-b-5">
                <input className="form-check-input" type="radio" onClick={ev => selectSurvey(ev)} value={survey.id} name="surveyId" id={`survey${survey.id}`} />
                <label className="form-check-label" htmlFor={`survey${survey.id}`}>
                  { survey.name }
                </label>
              </div>
            )
          })}
        </Modal.Body>
        <Modal.Footer>
          <Button variant="link" onClick={handleClose}>{ window.t('cancel') }</Button>
          <Button className="btn btn-primary ml-auto" disabled={submitting || !surveyId} onClick={ev => addSurveyToLection()}>
            { submitting &&
              <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
            }
            &#160;{ window.t('add') }
          </Button>
        </Modal.Footer>
      </Modal>
    </>
  );
}