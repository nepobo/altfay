import React from 'react'
import videojs from 'video.js'
import 'video.js/dist/video-js.css'

// video.js player from the docs: https://github.com/videojs/video.js/blob/master/docs/guides/react.md

const playerOptions = {
    fill: true,
    fluid: true,
    preload: 'auto',
    controls: true,
    responsive: true,
    autoplay: true,
    playbackRates: [0.5, 1, 1.5, 2],
    html5: {
      hls: {
        enableLowInitialPlaylist: true,
        smoothQualityChange: true,
        overrideNative: true,
      },
    },
}

class VideoPlayer extends React.Component {
  componentDidMount() {
    this.player = videojs(this.videoNode, playerOptions, function onPlayerReady() {
      console.log('onPlayerReady', this)
    })
    this.player.src([{ type: this.props.video.file_type,
                       src: this.props.video.url
                     },
                     { type: 'application/vnd.apple.mpegurl',
                       src: this.props.video.hls_url
                     },
                     { type: 'application/dash+xml',
                       src: this.props.video.dash_url
                     }]
                    )
    this.player.on('ended', () => {
      alert('ended')
    })                
  }

  componentWillUnmount() {
    //if (this.player) {
    //  this.player.dispose()
    //}
  }

  componentDidUpdate(prevProps) {
    if (this.player && prevProps.video.id !== this.props.video.id) {
      this.player.src([{ type: this.props.video.file_type,
                         src: this.props.video.url
                       },
                       { type: 'application/vnd.apple.mpegurl',
                         src: this.props.video.hls_url
                       },
                       { type: 'application/dash+xml',
                         src: this.props.video.dash_url
                       }]
                     )
    } 
  }

  // wrap the player in a div with a `data-vjs-player` attribute
  // so videojs won't create additional wrapper in the DOM
  // see https://github.com/videojs/video.js/pull/3856
  
  // use `ref` to give Video JS a reference to the video DOM element: https://reactjs.org/docs/refs-and-the-dom
  render() {
    return (
      <div data-vjs-player>
        <video ref={ node => this.videoNode = node } className="video-js vjs-default-skin vjs-big-play-centered"></video>
      </div>
    )
  }
}

export default VideoPlayer