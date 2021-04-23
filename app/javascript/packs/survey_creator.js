import React from 'react'
import ReactDOM from 'react-dom'
import SurveyCreator from '../components/SurveyCreator'

document.addEventListener('DOMContentLoaded', () => {
  ReactDOM.render(
    <SurveyCreator />,
    document.getElementById('surveyCreator'),
  )
})