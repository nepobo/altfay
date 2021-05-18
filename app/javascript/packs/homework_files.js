import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import GroupFilesTree from '../components/GroupFilesTree'

document.addEventListener('turbo:load', () => {
  const homeworkFilesTreeBtnContainer = document.getElementById('homeworkFilesTreeBtn')
  
  if (homeworkFilesTreeBtnContainer) {
    ReactDOM.render(
      <GroupFilesTree target="homework" />,
      homeworkFilesTreeBtnContainer
    )
  }
  
})