import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import SubmissionFilesUploader from './components/homework/SubmissionFilesUploader'

document.addEventListener('DOMContentLoaded', () => {
  var element = document.getElementById('submissionFilesUploaderBtn')
  if (element) {
    ReactDOM.render(
      <SubmissionFilesUploader />,
      element,
    )
  }  
})