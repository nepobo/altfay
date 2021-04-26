import React from 'react'
import ReactDOM from 'react-dom'
import PropTypes from 'prop-types'
import TransformationBook from '../components/TransformationBook'

document.addEventListener('DOMContentLoaded', () => {
  const bookElement = document.getElementById('transformationBook')
  const book = JSON.parse(bookElement.dataset.book)
  ReactDOM.render(
    <TransformationBook book={ book } />,
    document.getElementById('transformationBook'),
  )
})