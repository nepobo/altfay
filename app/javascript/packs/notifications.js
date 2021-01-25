import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import Notifications from '../components/Notifications'

document.addEventListener('DOMContentLoaded', () => {
  const current_user_id = window.current_user_id
  ReactDOM.render(
    <Notifications 
      current_user_id={current_user_id}
    />,
    document.getElementById('notificationsCenter'),
  )
})
