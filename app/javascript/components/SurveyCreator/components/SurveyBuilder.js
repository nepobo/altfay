import React, { useState } from 'react'
import SurveyTitle from './SurveyTitle'
import SurveyQuestion from './SurveyQuestion'
import { useInputValue } from '../hooks'
import Question from '../models/Question'
import ListController from '../controllers/ListController'

import '../styles.css'

export default function SurveyBuilder() {
  const [title, handleChangeTitle] = useInputValue('New Survey')
  const [questions, setQuestions] = useState([
    new Question({
      text: "What's your favorite color?",
      options: ["Blue", "Orange", "White", "Purple"]
    })
  ])

  const listController = new ListController(questions, setQuestions)
  
  console.log(listController)

  return (
    <div className="small-container">
      <SurveyTitle title={title} handleChangeTitle={handleChangeTitle} />

      <div>
        {questions.map((question, i) => (
          <SurveyQuestion
            key={question.id}
            question={question}
            setQuestion={question => listController.set(i, question)}
            removeQuestion={() => listController.remove(i)}
            moveQuestionUp={() => listController.moveUp(i)}
            moveQuestionDown={() => listController.moveDown(i)}
          />
        ))}
      </div>
      <button onClick={() => listController.add(new Question())} className="btn btn-white btn-xs mg-t-15">
        <i className="fas fa-plus icon" />
        Add Question
      </button>
    </div>
  )
}
