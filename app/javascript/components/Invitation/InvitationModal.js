import React, { useState } from 'react'
import { client } from './../Client'
import Loader from '../../helpers/Loader'
import { Modal, Button } from 'react-bootstrap'
import { toastrNotification } from '../../helpers/Toastr'

export default function InvitationModal({ groupId, companyId, userRole }) { 
  const [open, setOpen] = useState(false)
  const [submitting, setSubmitting] = useState(false)
  const [completed, setCompleted] = useState(false)
  const [contacts, setContacts] = useState([{ value: '', 
                                              type: 'phone', 
                                              error: '', 
                                              sending: false, 
                                              sent: false
                                            }])
  
  const handleOpen = (e) => {
    e.preventDefault()
    setOpen(true)
  }
  
  const handleClose = (e) => {
    if (e) { e.preventDefault() }
    setOpen(false)
  }
  
  const submit = () => {
    setSubmitting(true)
    setContactsSending()
    
    let newContacts = [...contacts]
    
    newContacts.forEach((contact, index) => {
      const invitationData = {
        phone: contact.value,
        group_id: groupId,
        company_id: companyId,
        role: userRole
      }
      
      client.createInvitation(invitationData)
      .then(response => {
        let error = ''
        if (!response.success) {
          error = response.error ? response.error : 'Unable to create invitation'
        }
        
        newContacts[index].sending = false
        newContacts[index].sent = true
        newContacts[index].error = error
        
        if (index === contacts.length - 1) {
          setSubmitting(false)
          setContacts(newContacts)
          setCompleted(true)
        }
      })
    })
  }
  
  const handleContactChange = (index, ev) => {
    let newContacts = contacts.map((contact, cIndex) => {
      const newContact = index === cIndex ? {...contact, value: ev.target.value} : contact
      return newContact
    })
    setContacts(newContacts)
  }
  
  const setContactsSending = () => {
    const newContacts = contacts.map(contact => {
      const newContact = {...contact, sending: true} 
      return newContact
    })
    setContacts(newContacts)
  }
    
  const addContactInput = (e, contactType) => {
    e.preventDefault()
    
    const newContact = {
      value: '',
      type: contactType,
      error: '',
      sending: false,
      sent: false
    }
    
    setContacts([...contacts, newContact])
  }
  
  const deleteContactInput = (index) => {
    let newContacts = [...contacts]
    newContacts.splice(index, 1)
    setContacts(newContacts)
  }
  
  const renderContactButtonIcon = (contact) => {
    if (contact.sent) {
      if (contact.error.length > 0) {
        return (<i className="fas fa-exclamation text-danger"></i>)
      } else {
        return (<i className="fas fa-check text-success"></i>)
      }  
    } else {
      if (contact.sending) {
        return (
          <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
        )
      } else {
        return (<i className="fas fa-times"></i>)
      } 
    }
  }
    
  return (
    <>
      <a className="dropdown-item" href="#" onClick={handleOpen}>
        Ivite by phone or email
      </a>  
      <Modal show={open} onHide={handleClose}>
        <Modal.Header closeButton>
          <Modal.Title className="modal-title tx-16">
             Invite user by phone or email
          </Modal.Title>
        </Modal.Header>
        <Modal.Body>
          <div className="row">
            <div className="col-12">
              { contacts.map((contact, index) => (
                  <div className="d-flex" key={'contact_'+index}>
                    { contact.type === 'phone'
                      ?
                      <input 
                        type="tel" 
                        name="contacts[]" 
                        id={'contact' + index} 
                        className="form-control mg-b-5" 
                        autoComplete="off" 
                        value={contact.value}
                        placeholder="+79123456789" 
                        onChange={ev => handleContactChange(index, ev)}
                      />
                      : 
                      <input 
                        type="email" 
                        name="contacts[]" 
                        id={'contact' + index} 
                        className="form-control mg-b-5" 
                        autoComplete="off" 
                        value={contact.value}
                        placeholder="user@example.com" 
                        onChange={ev => handleContactChange(index, ev)}
                      />
                    }
                    <button disabled={contact.sending || contact.sent} className="btn btn-default" onClick={() => deleteContactInput(index)}>
                      { renderContactButtonIcon(contact) }
                    </button>
                  </div>   
                ))
              }
            </div>
          </div>
          <div className="row">
            <div className="col-12">
              <a href="#" onClick={ev => addContactInput(ev, 'phone')}>Add phone</a>
              <a href="#" onClick={ev => addContactInput(ev, 'email')} className="mg-l-5">Add email</a>
            </div>
          </div>
        </Modal.Body>
        <Modal.Footer>
          <a href="#" className="btn btn-link" onClick={handleClose}>{ window.t('cancel') }</a>
          <Button className="btn btn-primary ml-auto" disabled={submitting || completed} onClick={() => submit()}>
            { submitting &&
              <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
            }
            &#160;{ window.t('add') }
          </Button>
        </Modal.Footer>
      </Modal>
    </>
  )
}
