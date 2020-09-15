import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import NewMessagesBox from './components/NewMessagesBox'

document.addEventListener('DOMContentLoaded', () => {
  ReactDOM.render(
    <NewMessagesBox />,
    document.getElementById('newMessagesCenter'),
  )
})
