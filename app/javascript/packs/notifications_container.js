import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import Notifications from './components/Notifications'

document.addEventListener('DOMContentLoaded', () => {
  ReactDOM.render(
    <Notifications />,
    document.getElementById('notificationsCenter'),
  )
})
