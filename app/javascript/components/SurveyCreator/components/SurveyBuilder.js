import React, { useState } from 'react'
import SurveyName from './SurveyName'
import SurveyQuestion from './SurveyQuestion'
import Question from '../models/Question'
import ListController from '../controllers/ListController'

import '../styles.css'

export default function SurveyBuilder({ survey, updateSurveyName }) {
  const [questions, setQuestions] = useState([])
  
  //new Question({
  //  text: "What's your favorite color?",
  //  options: ["Blue", "Orange", "White", "Purple"]
  //})

  const listController = new ListController(questions, setQuestions)
  
  //console.log(listController)

  return (
    <div className="small-container">
      <SurveyName survey={survey} updateSurveyName={updateSurveyName} />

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
            Add Question
          </button>
        </div> :
        <div>
          <div>
            There are no question in this survey
          </div>
          <button onClick={() => listController.add(new Question())} className="btn btn-white btn-xs mg-t-15">
            <i className="fas fa-plus icon" />
            Add Question
          </button>
        </div>
      }  
      
    </div>
  )
}
