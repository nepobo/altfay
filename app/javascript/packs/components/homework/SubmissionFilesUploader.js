import React from 'react'
import { client } from './../Client'
import Uppy from '@uppy/core'
import Russian from '@uppy/locales/lib/ru_RU'
import Tus from '@uppy/tus'
import { DashboardModal } from '@uppy/react'
import { toastrNotification } from './../../helpers/Toastr'

import '@uppy/core/dist/style.css'
import '@uppy/dashboard/dist/style.css'

class SubmissionFilesUploader extends React.Component {
  constructor (props) {
    super(props)

    this.state = {
      modalOpen: false,
      uploadedFiles: 0,
      isReady: true,
      submissionId: null,
      isLoading: false
    }
    
    const locale = window.locale == "ru" ? Russian : 'en_EN'

    this.uppy = new Uppy({
      restrictions: { maxNumberOfFiles: 10 },
      autoProceed: true,
      locale: locale
    }).use(Tus, { endpoint: window.upload_endpoint, chunkSize: 5*1024*1024 })
    
    this.uppy.on('upload-success', (file, response) => {
      let fileData = {title: file.name,
                      file_orig_name: file.name,
                      file_url: response.uploadURL,
                      file_size: file.size,
                      file_type: file.meta.type}
      this.createHomeworkSubmissionAttachment(fileData)
    })
    
    this.uppy.on('file-added', (file) => {
      //const afterUploadUsedSpace = this.state.usedSpace + file.size
      //if (afterUploadUsedSpace > this.state.storageLimit) {
      //  this.uppy.removeFile(file.id)
      //  toastr.error(window.t('file.storage_limit_is_exceeded'))
      //}
    })
    
    this.uppy.on('file-removed', (file, reason) => {
      console.log('Removed file', file)
      if (file.uploadURL) {
        client.deleteFile(file.uploadURL)  
      }
    })
    
    this.handleOpen = this.handleOpen.bind(this)
    this.handleClose = this.handleClose.bind(this)
  }
  
  componentDidMount() {
    //this.createEmptySubmission()
  }
  
  componentWillUnmount() {
    this.uppy.close()
  }
  
  handleOpen () {
    this.createEmptySubmission()
  }

  handleClose () {
    const { uploadedFiles, submissionId } = this.state
    
    if ( uploadedFiles == 0 && submissionId ) {
      client.deleteHomeworkSubmission(window.homework_id, submissionId)
    }
    
    this.setState({
      modalOpen: false
    }, () => {
      if (this.state.uploadedFiles > 0) { window.location.reload() }
    })
  }
  
  createEmptySubmission() {
    this.setState({ isLoading: true })
    client.createHomeworkSubmission(window.homework_id) 
    .then((response) => {
      console.log(response)
      if ( response.submission_id ) {
        this.setState({ submissionId: response.submission_id, 
                        modalOpen: true, 
                        isLoading: false 
                      })  
      } else {
        //toastr.error(window.t('file.storage_limit_is_exceeded'))
        toastr.error("Unable to upload")
      }
    })
  }
  
  createConversationFile(fileData) {
    client.createConversationFile(fileData, this.props.conversation.id)
    .then((response) => {
      if (response.file_id) {
        this.setState({ uploadedFiles: this.state.uploadedFiles + 1 })
        this.props.subscription.perform('create_conversation_message', 
                                         { message: "", 
                                           attachments: [response.file_id] })
      }
    })
  }

  render () {
    const { isLoading, modalOpen } = this.state
    
    console.log(modalOpen)
    
    return (
      <div>
        <button className="btn btn-sm btn-white d-flex align-items-center mg-r-5" onClick={this.handleOpen} disabled={isLoading}>
          { isLoading &&
            <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
          }
          <span className="d-none d-sm-inline mg-l-5">{ window.t("submission.new") }</span>
        </button>
        <DashboardModal
          uppy={this.uppy}
          closeModalOnClickOutside
          open={modalOpen}
          onRequestClose={this.handleClose}
          target={document.body}
          proudlyDisplayPoweredByUppy={false}
          showLinkToFileUploadResult={false}
          showRemoveButtonAfterComplete={true}
        />
      </div>
    );
  }
}

export default SubmissionFilesUploader