import React, { useState } from 'react'
import styled from 'styled-components'

export default function SurveyTitle({ title, handleChangeTitle }) {
  const [editing, setEditing] = useState(false)

  function toggleEditing() {
    setEditing(!editing)
  }

  return (
    <div className="row">
      <div className="col-12 mg-b-15">
        <div className="d-flex justify-content-between">
          <div>
            {editing ? (
              <input type="text" value={title} onChange={handleChangeTitle} className="form-control" />
            ) : (
              <h1>{ title }</h1>
            )}
          </div>
          <div>
            <button onClick={toggleEditing} className="btn btn-white">
              {editing ? (
                <>
                  <i className="fas fa-save icon" />
                  Save Title
                </>
              ) : (
                <>
                  <i className="fas fa-pen icon" />
                  Edit Title
                </>
              )}
            </button>
          </div>
        </div>
      </div>
    </div>
  )
}
