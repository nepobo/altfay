import React, { useState } from 'react'
import SurveyBuilder from './components/SurveyBuilder'
import SurveyReport from './components/SurveyReport'
import SurveyCreatorHeader from './components/SurveyCreatorHeader'
import { Route, Switch } from 'react-router-dom'

export default function SurveyCreator(props) {
  const locale = props.match.params.locale
  const pathname = props.location.pathname
  const [survey, setSurvey] = useState(props.survey)
        
  function updateSurveyName(newName) {
    setSurvey({ ...survey, name: newName })
  }
        
  return (
    <>
      <SurveyCreatorHeader survey={survey} locale={locale} pathname={pathname} />
      
      <Switch>
        <Route 
          exact 
          path="/:locale/tutor/surveys/:surveyId" 
          render={(props) => <SurveyBuilder 
                                {...props} 
                                survey={survey} 
                                updateSurveyName={updateSurveyName} 
                              />
                  }
        />
        <Route 
          exact 
          path="/:locale/tutor/surveys/:surveyId/report" 
          render={(props) => <SurveyReport {...props} survey={survey} />}
        />
      </Switch>
    </>  
  )
}