import React, { useState } from 'react'
import QuestionForm from './QuestionForm'
import { client } from '../../Client'

export default function SurveyQuestion({
  survey,
  question,
  setQuestion,
  removeQuestion,
  moveQuestionUp,
  moveQuestionDown
}) {
  const [editing, setEditing] = useState(!question.persisted)
  
  function toggleEditing() {
    setEditing(!editing)
  }
  
  function saveQuestion() {
    const data = { name: question.text,
                   qtype: question.type,
                   required: true,
                   options: question.options }
    
    if (question.persisted) {
      client.updateSurveyQuestion(survey.id, question.id, data)
      .then(response => {
        if (response.id) {
          setEditing(false)
        } else {
          alert('error')  
        }
      }) 
    } else {
      client.createSurveyQuestion(survey.id, data)
      .then(response => {
        if (response.id) {
          setEditing(false)
        } else {
          alert('error')  
        }
      })  
    }
  }
  
  function handleQuestionRemove() {
    if (!question.persisted) {
      removeQuestion()
      return
    }
    
    client.deleteSurveyQuestion(survey.id, question.id)
    .then(response => {
      removeQuestion()
    })
  }

  return (
    <div className="card mg-b-15">
      <div className="card-body">
        {editing ? (
          <QuestionForm question={question} setQuestion={setQuestion} />
        ) : (
          <>
            <p>{question.text}</p>
            {question.hasOptions ? (
              question.options.map((option, i) => (
                <label key={i} className="d-block">
                  <input
                    type={question.inputType}
                    id={option}
                    name={option}
                    value={option}
                    disabled
                  />
                  <span className="mg-l-10">
                    { option }
                  </span>
                </label>
              ))
            ) : (
              <textarea disabled className="form-control" />
            )}
          </>
        )}
        
        <div className="row">
          <div className="col-12 mg-t-15">
            {editing ? (
              <button onClick={e => saveQuestion()} className="btn btn-white btn-xs mg-r-5">
                <i className="fas fa-save icon" />
                Save Question
              </button>
            ) : (
              <button onClick={e => setEditing(true)} className="btn btn-white btn-xs mg-r-5">
                <i className="fas fa-pen icon" />
                Edit Question
              </button>
            )}
            { !editing &&
              <button onClick={e => handleQuestionRemove()} className="btn btn-white btn-xs">
                <i className="fas fa-trash-alt icon" />
                Delete Question
              </button>
            } 
          </div>
        </div>
        
        { /*
        <div className="row">
          <div className="col-12 mg-t-15">
            Move Question:{" "}
            <button onClick={moveQuestionUp} className="btn btn-white mg-r-5 mg-l-5 btn-xs">
              <i className="fas fa-angle-up icon" />
              Up
            </button>
            <button onClick={moveQuestionDown} className="btn btn-white btn-xs">
              <i className="fas fa-angle-down icon" />
              Down
            </button>
          </div>
        </div>
        */ }
      </div>
    </div>
  )
}
