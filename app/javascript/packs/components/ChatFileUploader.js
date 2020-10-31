import React from 'react'
import { client } from './Client'
import Uppy from '@uppy/core'
import Russian from '@uppy/locales/lib/ru_RU'
import Tus from '@uppy/tus'
import { DashboardModal } from '@uppy/react'
import { toastrNotification } from './../helpers/Toastr'

import '@uppy/core/dist/style.css'
import '@uppy/dashboard/dist/style.css'

class ChatFileUploader extends React.Component {
  constructor (props) {
    super(props)

    this.state = {
      uploadedFiles: 0,
      storageLimit: 0,
      usedSpace: 0,
      isReady: false
    }
    
    const locale = window.locale == "ru" ? Russian : 'en_EN'

    this.uppy = new Uppy({
      restrictions: { maxNumberOfFiles: 10 },
      autoProceed: true,
      locale: locale
    }).use(Tus, { endpoint: 'http://localhost:4000/files' })
    
    this.uppy.on('upload-success', (file, response) => {
      let fileData = {title: file.name,
                      file_orig_name: file.name,
                      file_url: response.uploadURL,
                      file_size: file.size,
                      file_type: file.type}
      if ( this.props.folderId ) {
        fileData.folder_id = this.props.folderId
      }
      this.createFile(fileData)
      const newUsedSpace = this.state.usedSpace + file.size
      this.setState(Object.assign({}, this.state, { usedSpace: newUsedSpace }))
    })
    
    this.uppy.on('file-added', (file) => {
      const afterUploadUsedSpace = this.state.usedSpace + file.size
      if (afterUploadUsedSpace > this.state.storageLimit) {
        this.uppy.removeFile(file.id)
        toastr.error(window.t('file.storage_limit_is_exceeded'))
      }
    })
    
    this.uppy.on('file-removed', (file, reason) => {
      console.log('Removed file', file)
      if (file.uploadURL) {
        client.deleteFile(file.uploadURL)  
      }
    })
    
    this.uppy.on('dashboard:modal-closed', () => {
      console.log('Modal is closed')
      this.props.handleFileUploaderClose()
    })
    
    this.uppy.on('dashboard:modal-open', () => {
      console.log('Modal is open')
    })
  }
  
  componentDidMount() {
    this.getUserFileStorageLimit()
  }
  
  getUserFileStorageLimit() {
    client.getTutorFileStorageLimit() 
    .then((response) => {
      this.setState({ storageLimit: parseFloat(response.limit), 
                      usedSpace: parseFloat(response.used_space),
                      isReady: true })
    })
  }
  
  createFile(fileData) {
    client.createFile(fileData)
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
    return (
      <div>
        <DashboardModal
          uppy={this.uppy}
          closeModalOnClickOutside
          open={this.props.open}
          target={document.body}
          proudlyDisplayPoweredByUppy={false}
          showLinkToFileUploadResult={false}
          showRemoveButtonAfterComplete={false}
        />
      </div>
    );
  }
}

export default ChatFileUploader