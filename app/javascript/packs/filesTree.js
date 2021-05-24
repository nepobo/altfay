import React from 'react'
import ReactDOM from 'react-dom'
import GroupFilesTree from '../components/GroupFilesTree'

document.addEventListener('turbo:load', () => {
  const filesTreeBtnContainer = document.getElementById('filesTreeBtn')
  
  if (filesTreeBtnContainer) {
    ReactDOM.render(
      <GroupFilesTree target="group" />,
      document.getElementById('filesTreeBtn'),
    )
  }
    
})