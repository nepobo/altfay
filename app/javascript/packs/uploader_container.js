import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import FileUploader from './components/FileUploader'

document.addEventListener('DOMContentLoaded', () => {
  ReactDOM.render(
    <FileUploader/>,
    document.getElementById('fileUploaderBtn'),
  )
})