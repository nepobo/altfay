import React, { useState } from 'react'
import ReactPlayer from 'react-player/lazy'

class ContentVideo extends React.Component {  
  
  state = {
    playing: true,
    playbackRate: 1,
    played: 0,
    loaded: 0,
    duration: 0,
    playbackRate: 1.0,
    volume: 0.8,
  }
  
  handleSeekMouseDown = e => {
    this.setState({ seeking: true })
  }

  handleSeekChange = e => {
    this.setState({ played: parseFloat(e.target.value) })
  }

  handleSeekMouseUp = e => {
    this.setState({ seeking: false })
    console.log(parseFloat(e.target.value))
    this.player.seekTo(parseFloat(e.target.value))
  }
  
  handleProgress = state => {
    console.log('onProgress', state)
    // We only want to update time slider if we are not currently seeking
    if (!this.state.seeking) {
      this.setState(state)
    }
  }
  
  ref = player => {
    this.player = player
  }
  
  render() {
    const { lection } = this.props,
          { playbackRate, playing, played, loaded, duration, volume } = this.state
    
    return (
      <div className="js-video-player">
        <div className="player-header">
          
        </div>
        <div className="player-content">
          <ReactPlayer 
            ref={this.ref}
            url={lection.content.url} 
            className='react-player'
            width='100%'
            height='100%'
            playing={playing}
            controls={false}
            playbackRate={playbackRate}
            onSeek={e => console.log('onSeek', e)}
            onProgress={this.handleProgress}
          />
        </div>
        <div className="player-progress" style={{width: '100%'}}>
          <input
            type='range' min={0} max={0.999999} step='any'
            value={played}
            onMouseDown={this.handleSeekMouseDown}
            onChange={this.handleSeekChange}
            onMouseUp={this.handleSeekMouseUp}
            style={{width: '100%'}}
          />
        </div>
        <div className="player-controls d-flex justify-content-between align-items-center">
          <div>
          </div>
          <div>
          
          </div>
        </div>
      </div>
    )
  }  
  
}

export default ContentVideo