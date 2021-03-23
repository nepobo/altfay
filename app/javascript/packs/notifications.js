import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import Notifications from '../components/Notifications'

document.addEventListener('DOMContentLoaded', () => {
  const element = document.getElementById('notificationsCenter'),
        current_user_id = window.current_user_id
  if (element) {
    ReactDOM.render(
      <Notifications 
        current_user_id={current_user_id}
      />,
      element,
    )
  }
})
