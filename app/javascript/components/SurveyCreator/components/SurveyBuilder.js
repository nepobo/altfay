import React, { useState } from 'react'
import SurveyQuestion from './SurveyQuestion'
import Question from '../models/Question'
import ListController from '../controllers/ListController'

import '../styles.css'

export default function SurveyBuilder({ survey }) {
  const surveyQuestions = survey.questions.map(question => {
    return new Question({
      id: question.id,
      text: question.name,
      type: question.qtype,
      options: question.options,
      required: question.required,
      persisted: true
    })
  })
  const [questions, setQuestions] = useState(surveyQuestions)
  const listController = new ListController(questions, setQuestions)
  
  return (
    <div className="small-container">
      
      { questions.length > 0 ? 
        <div>
          {questions.map((question, i) => (
            <SurveyQuestion
              key={question.id}
              survey={survey}
              question={question}
              setQuestion={question => listController.set(i, question)}
              removeQuestion={() => listController.remove(i)}
              moveQuestionUp={() => listController.moveUp(i)}
              moveQuestionDown={() => listController.moveDown(i)}
            />
          ))}
          <button onClick={() => listController.add(new Question())} className="btn btn-white btn-xs mg-t-15">
            <i className="fas fa-plus icon" />
            { window.t('survey.add_question') }
          </button>
        </div> :
        <div className="text-center">
          <div>
            { window.t('survey.no_questions_yet') }
          </div>
          <button onClick={() => listController.add(new Question())} className="btn btn-white btn-xs mg-t-15">
            <i className="fas fa-plus icon" />
            { window.t('survey.add_question') }
          </button>
        </div>
      }  
      
    </div>
  )
}
