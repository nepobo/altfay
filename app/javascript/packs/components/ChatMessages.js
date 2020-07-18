import React, { Component } from 'react'
import ActionCable  from 'actioncable'
import { client } from './Client'

class ChatMessages extends Component {  
  
  state = {
    messages: []
  }
  
  componentDidMount() {
    this.getMessages()
  }

  getMessages() {
    //client.getNotifications().
    //then((response) => {
    //  this.setState({ notifications: response.notifications, unreadCount: response.unreadCount })
    //});
  }

  render() {
    
    const { messages } = this.state
    
    return (
      <>
        <div className="media">
          <div className="avatar avatar-sm avatar-online"><span className="avatar-initial rounded-circle">k</span></div>
          <div className="media-body">
            <h6>katherine <small>Today at 1:30am</small></h6>

            <p>Hello everyone, this is my first message to this channel</p>
            <p>anybody here?</p>
          </div>
        </div>  
      </>
    )
  }
  
}

export default ChatMessages
