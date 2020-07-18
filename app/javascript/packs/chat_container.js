import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import ChatMessages from './components/ChatMessages'

document.addEventListener('DOMContentLoaded', () => {
  ReactDOM.render(
    <ChatMessages />,
    document.getElementById('chatMessages'),
  )
})
