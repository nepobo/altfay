import React from 'react'
import { client } from './Client'
import Uppy from '@uppy/core'
import Russian from '@uppy/locales/lib/ru_RU'
import Tus from '@uppy/tus'
import { DashboardModal } from '@uppy/react'

import '@uppy/core/dist/style.css'
import '@uppy/dashboard/dist/style.css'

class FileUploader extends React.Component {
  constructor (props) {
    super(props)

    this.state = {
      modalOpen: false,
      uploadedFiles: 0
    }
    
    const locale = this.props.currentLocale == "ru" ? Russian : 'en_EN'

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
    })

    this.handleOpen = this.handleOpen.bind(this)
    this.handleClose = this.handleClose.bind(this)
  }

  componentWillUnmount () {
    this.uppy.close()
  }

  handleOpen () {
    this.setState({
      modalOpen: true
    })
  }

  handleClose () {
    this.setState({
      modalOpen: false
    }, () => {
      if (this.state.uploadedFiles > 0) { window.location.reload() }
    })
  }
  
  createFile(fileData) {
    console.log("create file request")
    client.createFile(fileData)
    .then((response) => {
      this.setState({ uploadedFiles: this.state.uploadedFiles + 1 })
      console.log(response)
    })
  }

  render () {
    return (
      <div>
        <button className="btn btn-sm btn-white d-flex align-items-center mg-r-5" onClick={this.handleOpen}>
          <i data-feather="plus"></i> <span className="d-none d-sm-inline mg-l-5">{ window.t("add_files") }</span>
        </button>
        <DashboardModal
          uppy={this.uppy}
          closeModalOnClickOutside
          open={this.state.modalOpen}
          onRequestClose={this.handleClose}
          target={"body"}
          proudlyDisplayPoweredByUppy={false}
        />
      </div>
    );
  }
}

export default FileUploader