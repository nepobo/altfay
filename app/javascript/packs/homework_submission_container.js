import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import SubmissionFilesUploader from './components/homework/SubmissionFilesUploader'

document.addEventListener('DOMContentLoaded', () => {
  ReactDOM.render(
    <SubmissionFilesUploader />,
    document.getElementById('submissionFilesUploaderBtn'),
  )
})