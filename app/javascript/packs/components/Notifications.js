import React, { Component } from 'react'
import { client } from './Client'
import ActionCable  from 'actioncable'

class Notifications extends Component {  
  
  state = {
    unreadCount: 0,
    notifications: []
  }
  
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

  render() {
    
    const { notifications } = this.state
    
    return (
      <>
        <a href="" className="dropdown-link new-indicator" data-toggle="dropdown">
          <i data-feather="bell"></i>
          { this.state.unreadCount > 0 && 
            <span>{ this.state.unreadCount }</span>
          }  
        </a>
        <div className="dropdown-menu dropdown-menu-right">
          <div className="dropdown-header">
            { window.t("notification.notifications") }
          </div>
          { notifications.length === 0 &&
            <p className="dropdown-item" >{ window.t("notification.no_notification") }</p>
          }
          { notifications.length > 0 && notifications.map(notification => (
              <a href={ Routes.dashboard_notification_path(notification.id) } className="dropdown-item" key={notification.id} data-modal="true">
                <div className="media">
                  <div className="avatar avatar-sm">
                    <img src={ notification.avatar_url } className="rounded-circle" alt="" />
                  </div>
                  <div className="media-body mg-l-15">
                    <p>{ notification.message }</p>
                    <span>{ notification.date }</span>
                  </div>
                </div>
              </a>
            ))
          }
          {/*<div className="dropdown-footer">
            <a href="">{ window.t("notification.view_all_notifications") }</a>
          </div>*/}
        </div>
      </>
    )
  }
  
}

export default Notifications
