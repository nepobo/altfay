import React, { Component } from 'react'
import { client } from './Client'

class Notifications extends Component {  
  
  state = {
    unreadCount: 0,
    notifications: []
  }
  
  componentDidMount() {
    this.getNotifications()
  }

  getNotifications() {
    client.getNotifications().
    then((response) => {
      this.setState({ notifications: response.notifications, unreadCount: response.unreadCount })
    });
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
              <a href="" className="dropdown-item" key={notification.id}>
                <div className="media">
                  <div className="avatar avatar-sm">
                    <img src={ notification.avatar_url } className="rounded-circle" alt="" />
                  </div>
                  <div className="media-body mg-l-15">
                    <p>{ notification.message }</p>
                    <span>Mar 15 12:32pm</span>
                  </div>
                </div>
              </a>
            ))
          }
          <div className="dropdown-footer">
            <a href="">{ window.t("notification.view_all_notifications") }</a>
          </div>
        </div>
      </>
    )
  }
  
}

export default Notifications
