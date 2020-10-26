import React, { Component } from 'react'
import ActionCable  from 'actioncable'
import { client } from './Client'
import { Waypoint } from 'react-waypoint'
import { Element, animateScroll as scroll, scroller } from 'react-scroll'
import debounce from 'lodash/debounce'

class ConversationMessages extends Component {  
  
  state = {
    messages: [],
    page: 1,
    isLoading: false,
    messagesEnded: false
  }
  
  constructor(props) {
    super(props)
    this.loadMoreMessages = debounce(this.loadMoreMessages, 200)
  }
  
  componentDidMount() {
    this.loadMoreMessages()
  }
  
  componentDidUpdate(prevProps, prevState) {
    if (prevState.messages !== this.state.messages && prevState.page === 1) {
      this.scrollToBottom()
    }
    if (prevProps.search !== this.props.search) {
      this.setState({ 
        page: 1, 
        messages: [], 
        messagesEnded: false 
      }, () => {
        this.loadMoreMessages()
      })
    }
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
    client.getConversationMessages(this.state.page, this.props.conversation.id, this.props.search)
    .then((messages) => {
       const messagesEnded = messages.length > 0 ? false : true
       let page = this.state.page
       this.setState({  messages: messages.concat(this.state.messages), page: page += 1, isLoading: false, messagesEnded: messagesEnded })
       if ( topMessage && page !== 1 ) {
         scroller.scrollTo('message'+topMessage.id, {})
       }
    })
  }

  renderWaypoint = () => {
    if (!this.state.messagesEnded) {
      return (
        <Waypoint
          onEnter={this.loadMoreMessages.bind(this)}
          bottomOffset="100px"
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
                  <div className={"mb-3 " + (attachment.is_video ? "video-attachment" : "document-attachment") } key={ "attachment" + attachment.id } >
                    { attachment.deleted &&
                      <div dangerouslySetInnerHTML={{__html: `<small>*${window.t('chat.conversation.attachment_deleted')}</small>`}} />
                    }
                    { attachment.is_video && !attachment.deleted &&
                      <div className="card">
                        <a href={ Routes.dashboard_pupil_video_path(attachment.attachment_id) } data-modal="true" >
                          <img src={ attachment.image_url } className="card-img-top" alt={ attachment.name } />
                        </a>
                        <div className="card-body">
                          <a href={ Routes.dashboard_pupil_video_path(attachment.attachment_id) } className="card-link" data-modal="true" >
                            { attachment.name }
                          </a>
                        </div>
                      </div>
                    }
                    { !attachment.is_video && !attachment.deleted &&
                      <div className="row no-gutters">
                        <div className="col-md-3 col-4">
                          <a href={ attachment.url } target="_blank">
                            <img src={ attachment.image_url } className="card-img" alt={ attachment.name } />
                          </a>
                        </div>
                        <div className="col-md-9 col-8">
                          <div className="card-body">
                            <a href={ attachment.url } className="card-link" target="_blank">
                              { attachment.name }
                            </a>
                          </div>
                        </div>
                      </div>
                    }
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
