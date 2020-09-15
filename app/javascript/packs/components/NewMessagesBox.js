import React, { Component } from 'react'
import { client } from './Client'
import ActionCable  from 'actioncable'

class NewMessagesBox extends Component {  
  
  state = {
    unreadConversations: [],
    unreadCount: 2
  }
  
  /*
  subscription = {}
  channelName = "NotificationsChannel"
  
  componentDidMount() {    
    let _this = this
    
    this.getNotifications()
    
    let listener = {
      received(data) {
        switch(data.action) {
        case 'new_notification':
          _this.addNewNotification(data)
          break
        case 'update_unread_notifications_size':
          _this.updateUnreadNotificationsSize(data)
          break
        }
        console.log("received, channel:" + _this.channelName, data)
      }
    }

    ActionCable.debugging = true
    window.cable = ActionCable.createConsumer("/cable")
    this.subscription = window.cable.subscriptions.create({ channel: this.channelName }, listener)
    if ( this.subscription ) { this.setState({ subscriptionActive: true }) }
  }
  
  componentWillUnmount() {
    if (this.subscription) {
      setTimeout(() => {console.log('unsubscribed'); this.subscription.unsubscribe()}, 100);
    }
  }
  
  getNotifications() {
    client.getNotifications().
    then((notifications) => {
      const unreadCount = notifications.filter(notification => !notification.is_read).length
      this.setState({ notifications: notifications, unreadCount: unreadCount })
    });
  }
  
  addNewNotification(data) {
    const newNotification = JSON.parse(data.notification)
    this.setState({ notifications: this.state.notifications.concat([newNotification]), 
                    unreadCount: this.state.unreadCount + 1 })
  }
  
  updateUnreadNotificationsSize(data) {
    this.setState({ unreadCount: data.unread_size })
  }
  */

  render() {
    
    const { unreadConversations, unreadCount } = this.state
    
    return (
      <>
        <a href="" className="dropdown-link new-indicator" data-toggle="dropdown">
          <i data-feather="message-square"></i>
          { unreadCount > 0 && 
            <span>{ unreadCount }</span>
          }  
        </a>
        <div className="dropdown-menu dropdown-menu-right">
          <div className="dropdown-header">
            { window.t("message.messages") }
          </div>
          { unreadConversations.length === 0 &&
            <p className="dropdown-item" >{ window.t("message.no_messages") }</p>
          }
          { unreadConversations.length > 0 && unreadConversations.map(conversation => (
              <a href={ Routes.dashboard_conversation_path(conversation.id) } className="dropdown-item" key={conversation.id} >
                <div className="media">
                  <div className="avatar avatar-sm">
                    <img src={ conversation.avatar_url } className="rounded-circle" alt="" />
                  </div>
                  <div className="media-body mg-l-15">
                    <p>{ conversation.message }</p>
                    <span>{ conversation.date }</span>
                  </div>
                </div>
              </a>
            ))
          }
        </div>
      </>
    )
  }
  
}

export default NewMessagesBox
