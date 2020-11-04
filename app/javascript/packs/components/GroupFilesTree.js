import React from 'react'
import { client } from './Client'
import Loader from './../helpers/Loader'
import ModalBody from 'react-bootstrap/ModalBody'
import ModalFooter from 'react-bootstrap/ModalFooter'
import ModalHeader from 'react-bootstrap/ModalHeader'
import ModalTitle from 'react-bootstrap/ModalTitle'
import Modal from 'react-bootstrap/Modal'
import Button from 'react-bootstrap/Button'
import CheckboxTree from 'react-checkbox-tree'

import 'react-checkbox-tree/lib/react-checkbox-tree.css'

class GroupFilesTree extends React.Component {
  
  state = {
    open: false,
    checked: [],
    expanded: [],
    nodes: [],
    isLoading: true,
    buttonDisabled: false
  }
  
  componentDidMount() {
    client.getFileStructure().
    then((response) => {
      this.setState({ nodes: JSON.parse(response.file_structure), isLoading: false })
    })
  }

  handleOpen = () => {
    this.setState({ open: true, checked: [] }) 
  }

  handleClose = () => {
    this.setState({ open: false }) 
  }
  
  onCheck = (checked) => {
    this.setState({ checked })
  }

  onExpand = (expanded) => {
    this.setState({ expanded })
  }
  
  sendFiles = () => {
    this.setState({ buttonDisabled: true })
    client.createGroupFiles(this.state.checked, window.group_id).
    then((response) => {
      document.location.reload()
    })
  }
  
  render () {
    const { checked, expanded, nodes, isLoading, buttonDisabled } = this.state
    
    return (
      <>
        <a className="btn btn-sm btn-white d-flex align-items-center mg-r-5" href="#" onClick={() => this.handleOpen()}>
          <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-plus"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg> 
          <span className="d-none d-sm-inline mg-l-5">
            { window.t("file.add_files") }
          </span>
        </a>  
        <Modal show={this.state.open} onHide={this.handleClose}>
          <Modal.Header closeButton>
            <Modal.Title>{ window.t('chat.conversation.choose_files') }</Modal.Title>
          </Modal.Header>
          <Modal.Body>
            { this.state.isLoading && 
              <Loader />
            }
            { !this.state.isLoading && 
              <CheckboxTree
                  checked={checked}
                  expanded={expanded}
                  iconsClass="fa5"
                  noCascade
                  nodes={nodes}
                  onCheck={this.onCheck}
                  onExpand={this.onExpand}
                  onlyLeafCheckboxes={false}
              />
            }  
          </Modal.Body>
          <Modal.Footer>
            <a href="#" className="btn btn-link" onClick={() => this.handleClose()}>{ window.t('cancel') }</a>
            <Button className="btn btn-primary ml-auto" disabled={buttonDisabled} onClick={this.sendFiles}>
              { buttonDisabled &&
                <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
              }
              &#160;{ window.t('add') }
            </Button>
          </Modal.Footer>
        </Modal>
      </>
    );
  }
}

export default GroupFilesTree