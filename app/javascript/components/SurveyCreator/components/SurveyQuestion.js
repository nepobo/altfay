import React, { useState } from 'react'
import QuestionForm from './QuestionForm'

export default function SurveyQuestion({
  question,
  setQuestion,
  removeQuestion,
  moveQuestionUp,
  moveQuestionDown
}) {
  const [editing, setEditing] = useState(true)

  function toggleEditing() {
    setEditing(!editing)
  }

  return (
    <div className="card">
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
            <button onClick={toggleEditing} className="btn btn-white btn-xs mg-r-5">
              {editing ? (
                <>
                  <i className="fas fa-save icon" />
                  Save Question
                </>
              ) : (
                <>
                  <i className="fas fa-pen icon" />
                  Edit Question
                </>
              )}
            </button>
            <button onClick={removeQuestion} className="btn btn-white btn-xs">
              <i className="fas fa-trash-alt icon" />
              Delete Question
            </button>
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
