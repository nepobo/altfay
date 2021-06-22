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
  
  function handleChangeRequired(e) {
    setQuestion(question.merge({ required: !question.required }))
  }

  function setOptions(options) {
    setQuestion(question.merge({ options }))
  }
  
  function inputNameByCode(code) {
    let inputName
    switch (code) {
      case Question.TYPES.TEXT:
        inputName = window.t('survey.short_answer')
        break;
      case Question.TYPES.SINGLE:
        inputName = window.t('survey.options_pick_one')
        break;  
      default:
        inputName = window.t('survey.options_pick_many')
    }
    return inputName
  }

  const listController = new ListController(question.options, setOptions)

  return (
    <div>
      <div className="row">
        <div className="col-12">
          <label>{ window.t('survey.question_text') }:</label>
          <input type="text" className="form-control" value={question.text} onChange={handleChangeText} />
        </div>

        <div className="col-12 mg-t-10">
          <label htmlFor="question-type">{ window.t('survey.question_type') }:</label>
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
              <div className="mg-b-10">{ window.t('survey.options') }:</div>

              {question.options.map((option, i) => (
                <div className="d-flex mg-b-10" key={i}>
                  <input
                    type="text"
                    placeholder={window.t('survey.enter_option')}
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
                  { window.t('survey.add_option') }
                </button>
              </p>
            </fieldset>
          )}
        </div>
      </div>
      
      <div className="row">
        <div className="col-12">
          <div className="form-check">
            <input className="form-check-input" type="checkbox" checked={question.required} onChange={handleChangeRequired} id="requiredCheck" />
            <label className="form-check-label" htmlFor="requiredCheck">
              { window.t('survey.required') }
            </label>
          </div>
        </div>
      </div>
    </div>
  );
}
