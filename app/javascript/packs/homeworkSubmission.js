import React from 'react'
import ReactDOM from 'react-dom'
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