import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import SubmissionFilesUploader from '../components/SubmissionFilesUploader'

document.addEventListener('turbo:load', () => {
  const submissionFilesUploaderBtnContainer = document.getElementById('submissionFilesUploaderBtn')
  
  if (submissionFilesUploaderBtnContainer) {
    ReactDOM.render(
      <SubmissionFilesUploader />,
      submissionFilesUploaderBtnContainer,
    )
  }
    
})