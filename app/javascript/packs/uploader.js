import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import FileUploader from '../components/FileUploader'

document.addEventListener('turbo:load', () => {
  const currentLocale = window.locale
  const uploaderBtnContainer = document.getElementById('fileUploaderBtn')
  
  if (uploaderBtnContainer) {
    const folderId = uploaderBtnContainer.dataset.folder
    
    ReactDOM.render(
      <FileUploader
        currentLocale={currentLocale}
        folderId={folderId}
      />,
      uploaderBtnContainer
    )
  }
  
})