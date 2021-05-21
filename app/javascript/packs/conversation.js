import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import Conversation from '../components/Conversation'

document.addEventListener('turbo:load', () => {
  const conversationContainer = document.getElementById('conversationContainer')
  const conversation = window.conversation
  const can_update_conversation = window.can_update_conversation
  const current_user_id = window.current_user_id
  
  if (conversation && conversationContainer) {
    ReactDOM.render(
      <Conversation 
        conversation={conversation} 
        can_update_conversation={can_update_conversation} 
        current_user_id={current_user_id}
      />,
      conversationContainer,
    )
  }  
})
