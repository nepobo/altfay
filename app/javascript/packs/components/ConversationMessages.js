import React, { Component } from 'react'
import ActionCable  from 'actioncable'
import { client } from './Client'

class ConversationMessages extends Component {  
  
  state = {
    messages: [],
    page: 1,
    isLoading: false,
    messagesEnded: false
  }
  
  componentDidMount() {
    this.getMessages()
  }
  
  
  addMessage(newMessage) {
    this.setState({ messages: this.state.messages.concat([newMessage]) })
  }

  getMessages() {
    client.getConversationMessages(this.props.conversation.id).
    then((messages) => {
      this.setState({ messages: messages })
    });
  }

  render() {
    
    const { messages } = this.state
    
    return (
      <div className="chat-group">
        { messages.map(message => (
          <div className="media" key={"message" + message.id}>
            { !message.user.avatar_present && 
              <div className="avatar avatar-sm">
                <span className="avatar-initial rounded-circle">{ message.user.first_name.charAt(0).toUpperCase() }</span>
              </div>
            }
            { message.user.avatar_present &&
              <div className="avatar avatar-sm">
                <img src={ message.user.avatar_url } className="rounded-circle" />
              </div>
            }
            <div className="media-body">
              <h6>{ message.user.first_name } <small>{ message.created_date }</small></h6>
              <div dangerouslySetInnerHTML={{__html: message.body}} />
            </div>
          </div>
        ))}  
      </div>
    )
  }
  
}

export default ConversationMessages
