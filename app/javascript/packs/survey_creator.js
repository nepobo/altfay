import React from 'react'
import ReactDOM from 'react-dom'
import SurveyCreator from '../components/SurveyCreator'
import { BrowserRouter as Router, Route } from 'react-router-dom'

document.addEventListener('DOMContentLoaded', () => {
  const surveyContainer = document.getElementById('surveyCreator'),
        survey = JSON.parse(surveyContainer.dataset.survey)
  ReactDOM.render(
    <Router>
      <Route 
        path="/:locale/tutor/surveys/:surveyId"
        render={(props) => <SurveyCreator {...props} survey={survey} />} 
      />
    </Router>,
    document.getElementById('surveyCreator'),
  )
})