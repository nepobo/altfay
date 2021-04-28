import React, { useState } from 'react'
import Question from '../models/Question'
import ListController from '../controllers/ListController'

export default function QuestionForm({ question, setQuestion }) {  
  function handleChangeText(e) {
    setQuestion(question.merge({ text: e.target.value }))
  }

  function handleChangeType(e) {
    setQuestion(question.merge({ type: e.target.value }))
  }

  function setOptions(options) {
    setQuestion(question.merge({ options }))
  }
  
  function inputNameByCode(code) {
    let inputName
    switch (code) {
      case Question.TYPES.TEXT:
        inputName = "Short Answer"
        break;
      case Question.TYPES.SINGLE:
        inputName = "Options: Pick One"
        break;  
      default:
        inputName = "Options: Pick Many"
    }
    return inputName
  }

  const listController = new ListController(question.options, setOptions)

  return (
    <div>
      <div className="row">
        <div className="col-12">
          <label>Question Text:</label>
          <input type="text" className="form-control" value={question.text} onChange={handleChangeText} />
        </div>

        <div className="col-12 mg-t-10">
          <label htmlFor="question-type">Question Type:</label>
          <select
            id="question-type"
            value={question.type}
            onChange={handleChangeType}
            className="form-control"
          >
            {Object.values(Question.TYPES).map(type => (
              <option key={type} value={type}>
                { inputNameByCode(type) }
              </option>
            ))}
          </select>
        </div>
      </div>

      <div className="row">
        <div className="col-12 mg-t-10">
          {question.hasOptions && (
            <fieldset>
              <legend>Options</legend>

              {question.options.map((option, i) => (
                <div className="d-flex mg-b-10" key={i}>
                  <input
                    type="text"
                    placeholder="Enter option"
                    name={option}
                    value={option}
                    className="form-control mg-r-5"
                    onChange={e => listController.set(i, e.target.value)}
                  />
                  <div className="d-flex justify-content-end">
                    <button onClick={() => listController.moveUp(i)} className="btn btn-white mg-r-5">
                      <i className="fas fa-angle-up" />
                    </button>
                    <button onClick={() => listController.moveDown(i)} className="btn btn-white mg-r-5">
                      <i className="fas fa-angle-down" />
                    </button>
                    <button onClick={() => listController.remove(i)} className="btn btn-white">
                      <i className="fas fa-trash-alt" />
                    </button>
                  </div>
                </div>
              ))}
              <p>
                <button onClick={() => listController.add("")} className="btn btn-white btn-xs">
                  <i className="fas fa-plus icon" />
                  Add Option
                </button>
              </p>
            </fieldset>
          )}
        </div>
      </div>
    </div>
  );
}
