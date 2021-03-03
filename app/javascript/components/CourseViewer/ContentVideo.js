import React, { useState } from 'react'
import ReactPlayer from 'react-player/lazy'

const ContentVideo = (props) => { 
  const { lection } = props

  return (
    <ReactPlayer 
      url={lection.content.url} 
      className='react-player'
      width='100%'
      height='100%'
      playing={false}
      controls={true}
    />
  )
}

export default ContentVideo