import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import FileUploader from '../components/FileUploader'

document.addEventListener('DOMContentLoaded', () => {
  const currentLocale = window.locale
  const uploaderBtn = document.getElementById('fileUploaderBtn')
  const folderId = uploaderBtn.dataset.folder
  ReactDOM.render(
    <FileUploader
      currentLocale={currentLocale}
      folderId={folderId}
    />,
    document.getElementById('fileUploaderBtn'),
  )
})