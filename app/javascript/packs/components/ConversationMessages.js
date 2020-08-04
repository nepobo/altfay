import React, { Component } from 'react'
import ActionCable  from 'actioncable'
import { client } from './Client'
import { Waypoint } from 'react-waypoint'
import { Element, animateScroll as scroll, scroller } from 'react-scroll'

class ConversationMessages extends Component {  
  
  state = {
    messages: [],
    page: 1,
    isLoading: false,
    messagesEnded: false
  }
  
  componentDidMount() {
    this.loadMoreMessages()
    this.scrollToBottom()
  }
  
  scrollToBottom = () => {
    scroller.scrollTo('convoBottomSide', {
      duration: 500,
      delay: 10,
      smooth: true,
      containerId: 'chat'
    })
  }
  
  addMessage(newMessage) {
    this.setState({ messages: this.state.messages.concat([newMessage]) })
    if ( newMessage.user.id === this.props.current_user_id ) {
      this.scrollToBottom()
    }
  }
  
  loadMoreMessages() {
    if (this.state.isLoading) return
    this.setState({ isLoading: true })
    const topMessage = this.state.messages[0]
    client.getConversationMessages(this.state.page, this.props.conversation.id)
    .then((messages) => {
       const messagesEnded = messages.length > 0 ? false : true
       this.setState({  messages: messages.concat(this.state.messages), page: this.state.page += 1, isLoading: false, messagesEnded: messagesEnded })
       if ( topMessage && this.state.page !== 1 ) {
         scroller.scrollTo('message'+topMessage.id, {})
       }
    })
  }

  renderWaypoint = () => {
    if (!this.state.messagesEnded) {
      return (
        <Waypoint
          onEnter={this.loadMoreMessages.bind(this)}
          bottomOffset="50px"
        />
      )
    }
  }

  renderLoader = () => {
    if (this.state.isLoading && !this.state.messagesEnded) {
      return (
        <div className="row">
          <div className="col-md-12 text-center pt-3">
            <div className="spinner-border text-primary" role="status">
              <span className="sr-only">Loading...</span>
            </div>
          </div>
        </div>
      )
    }
  }

  render() {
    
    const { messages } = this.state
    
    return (
      <div className="chat-group">
        { this.renderLoader() }
        { this.renderWaypoint() }
        { messages.map(message => (
          <Element name={'message'+message.id} key={'convMessage'+message.id} className="element">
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
                { message.attachments.map(attachment => (
                  <div className="media" key={"attachment" + attachment.id}>
                    <img className="mr-3" src={ attachment.image_url } alt={ attachment.name } />
                    <div className="media-body">
                      <a href={ attachment.url } className="mt-0">
                        { attachment.name }
                      </a>
                    </div>
                  </div>
                ))}
              </div>
            </div>                
          </Element> 
        ))}
        <Element name="convoBottomSide"></Element>  
      </div>
    )
  }
  
}

export default ConversationMessages
