import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'

const Chat = props => (
  <h1>Hello, world!</h1>
);

document.addEventListener('DOMContentLoaded', () => {
  ReactDOM.render(
    <Chat />,
    document.body.appendChild(document.createElement('div')),
  )
})
