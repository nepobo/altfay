import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import Conversation from './components/Conversation'

document.addEventListener('DOMContentLoaded', () => {
  const conversation = window.conversation
  const can_update_conversation = window.can_update_conversation
  ReactDOM.render(
    <Conversation conversation={conversation} can_update_conversation={can_update_conversation} />,
    document.getElementById('conversationContainer'),
  )
})
