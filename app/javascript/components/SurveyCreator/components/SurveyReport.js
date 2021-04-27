import React, { useState } from 'react'

export default function SurveyReport(props) {
  const survey = props.survey
  
  return (
    <div className="text-center">
      Survey report { survey.name }
    </div>
  )
}
