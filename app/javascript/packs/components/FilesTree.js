import React from 'react'
import { client } from './Client'
import ModalBody from 'react-bootstrap/ModalBody'
import ModalFooter from 'react-bootstrap/ModalFooter'
import ModalHeader from 'react-bootstrap/ModalHeader'
import ModalTitle from 'react-bootstrap/ModalTitle'
import Modal from 'react-bootstrap/Modal'
import Button from 'react-bootstrap/Button'
import CheckboxTree from 'react-checkbox-tree'

import 'react-checkbox-tree/lib/react-checkbox-tree.css'

class FilesTree extends React.Component {
  
  state = {
    modalOpen: false,
    checked: [],
    expanded: [],
    nodes: []
  }
  
  componentDidMount() {
    client.getFileStructure().
    then((response) => {
      console.log(response)
      this.setState({ nodes: JSON.parse(response.file_structure) })
    })
  }

  handleOpen = () => {
    this.setState({ modalOpen: true, checked: [] }) 
  }

  handleClose = () => {
    this.setState({ modalOpen: false }) 
  }
  
  onCheck = (checked) => {
    this.setState({ checked });
  }

  onExpand = (expanded) => {
    this.setState({ expanded });
  }
  
  getChecked = () => {
    console.log(this.state.checked)
    this.props.subscription.perform('create_conversation_message', { message: "", attachments: this.state.checked });
    this.handleClose()
  }
  
  render () {
    const { checked, expanded, nodes } = this.state
    
    console.log(nodes)
    
    return (
      <>
        <a href="#" onClick={this.handleOpen} data-toggle="tooltip" title={ window.t("chat.conversation.add_file") } className="chat-plus">
          <i data-feather="plus"></i>
        </a>

        <Modal show={this.state.modalOpen} onHide={this.handleClose}>
          <Modal.Header closeButton>
            <Modal.Title>Modal heading</Modal.Title>
          </Modal.Header>
          <Modal.Body>
            <CheckboxTree
                checked={checked}
                expanded={expanded}
                iconsClass="fa5"
                noCascade
                nodes={nodes}
                onCheck={this.onCheck}
                onExpand={this.onExpand}
                onlyLeafCheckboxes={true}
            />
          </Modal.Body>
          <Modal.Footer>
            <Button variant="secondary" onClick={this.handleClose}>
              Close
            </Button>
            <Button variant="primary" onClick={this.getChecked}>
              Save Changes
            </Button>
          </Modal.Footer>
        </Modal>
      </>
    );
  }
}

export default FilesTree