import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import GroupFilesTree from '../components/GroupFilesTree'

document.addEventListener('DOMContentLoaded', () => {
  ReactDOM.render(
    <GroupFilesTree target="homework" />,
    document.getElementById('homeworkFilesTreeBtn'),
  )
})