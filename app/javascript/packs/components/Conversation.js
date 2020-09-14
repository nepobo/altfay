import React, { Component } from 'react'
import ActionCable  from 'actioncable'
import { client } from './Client'
import ConversationMessages from './ConversationMessages'
import ConversationMessageForm from './ConversationMessageForm'
import { toastrNotification } from './../helpers/Toastr';

class Conversation extends Component {  
  
  state = {
    subscriptionActive: false,
    search: ""
  }
  
  subscription = {}
  channelName = "ConversationChannel"
  
  componentDidMount() {    
    let _this = this;
    
    let listener = {
      received(data) {
        switch(data.action) {
        case 'create_message':
          _this.addNewMessage(data)
          break
        }
        console.log("received, channel:" + _this.channelName, data)
      }
    }

    ActionCable.debugging = true
    window.cable = ActionCable.createConsumer("/cable")
    this.subscription = window.cable.subscriptions.create({ channel: this.channelName, conversation_id: this.props.conversation.id }, listener)
    if ( this.subscription ) { this.setState({ subscriptionActive: true }) }
  }
  
  componentWillUnmount() {
    if (this.subscription) {
      setTimeout(() => {console.log('unsubscribed'); this.subscription.unsubscribe()}, 100);
    }
  }
  
  addNewMessage(data) {
    if (data.success == true) {
      const messageData = JSON.parse(data.message)
      this.refs.messagesList.addMessage(messageData)
      if (this.refs.messageForm !== undefined) { this.refs.messageForm.reset() }
    } else {
      if ( data.author_id === this.props.current_user_id ) {
        toastrNotification({ success: false, message: data.errors })
      }
    }
  }
  
  onSearchChange = (evt) => {
    this.setState({ search: evt.target.value })
  } 
  
  render() {
    
    const { conversation, can_update_conversation } = this.props
                
    return (
      <>
        <div className="chat-content-header">
          <h6 id="channelTitle" className="mg-b-0">
            { conversation.name }
          </h6>
          <div className="d-flex">
            { conversation.convo_mode == "group" && can_update_conversation &&
              <nav id="channelNav">
                <a  href={ Routes.candidates_dashboard_conversation_participants_path(conversation.id) } data-modal="true" >
                  <span data-toggle="tooltip" title={ window.t('chat.conversation.add_participants') }>
                    <i data-feather="user-plus"></i>
                  </span>
                </a>
                <a id="showMemberList" href="" data-toggle="tooltip" title={ window.t('chat.conversation.participants_list') } className="d-flex align-items-center">
                  <i data-feather="users"></i>
                  <span className="tx-medium mg-l-5">
                    { conversation.participants_size }
                  </span>
                </a>
                <a  href={ Routes.edit_dashboard_conversation_path(conversation.id) } data-modal="true" >
                  <span data-toggle="tooltip" title={ window.t("edit") }>
                    <i data-feather="edit"></i>
                  </span>
                </a>
                <a  href={ Routes.dashboard_conversation_path(conversation.id) } data-method="delete" data-confirm={ window.t("chat.conversation.destroy_confirm_text") } >
                  <span data-toggle="tooltip" title={ window.t("delete") }>
                    <i data-feather="delete"></i>
                  </span>
                </a>
              </nav>
             }
             { conversation.convo_mode == "direct" && can_update_conversation &&
                <nav id="directNav">
                  <a href={ Routes.dashboard_conversation_path(conversation.id) } data-method="delete" data-confirm={ window.t("chat.conversation.destroy_confirm_text") } >
                    <span data-toggle="tooltip" title={ window.t("delete") } >
                      <i data-feather="delete"></i>
                    </span>
                  </a>
                </nav>
             }
             <div className="search-form mg-l-15 d-none d-sm-flex">
               <input type="search" onChange={this.onSearchChange} className="form-control" placeholder={ window.t('search') } />
               <button className="btn" type="button"><i data-feather="search"></i></button>
             </div> 
          </div>
        </div>

        <div className="chat-content-body" id="chat">
          <ConversationMessages 
            subscription={ this.subscription }  
            conversation={ this.props.conversation }
            current_user_id={ this.props.current_user_id }
            search={ this.state.search }
            ref="messagesList" 
          />
        </div>

        <div className="chat-sidebar-right">
          <div className="pd-y-20 pd-x-10">
            <div className="chat-member-list">
              { conversation.groups.length > 0 && 
                <div>
                  <div className="tx-10 tx-uppercase tx-medium tx-color-03 tx-sans tx-spacing-1 pd-l-10">{ window.t('chat.conversation.groups_list') }</div>
                  { conversation.groups.map(group => (
                    <div className="media" key={"group" + group.id}>
                      <div className="media-body">
                        <h6 className="mg-b-0">
                          { group.name }
                          <a href={ Routes.dashboard_conversation_group_path(conversation.id, group.id) } data-method="delete" >
                            <span data-toggle="tooltip" title={ window.t("delete") } >
                              <i data-feather="delete"></i>
                            </span>
                          </a>  
                        </h6>
                      </div>
                    </div>
                  ))}
                  <div className="mb-2"></div>
                </div>
              }
              { conversation.participants.length > 0 &&
                <div>
                  <div className="tx-10 tx-uppercase tx-medium tx-color-03 tx-sans tx-spacing-1 pd-l-10">{ window.t('chat.conversation.participants_list') }</div>
                  { conversation.participants.filter(p => this.props.current_user_id !== p.id).map(participant => (
                    <div className="media" key={"participant" + participant.id}>
                      { !participant.avatar_present && 
                        <div className="avatar avatar-xs">
                          <span className="avatar-initial rounded-circle">{ participant.first_name.charAt(0).toUpperCase() }</span>
                        </div>
                      }
                      { participant.avatar_present &&
                        <div className="avatar avatar-xs">
                          <img src={ participant.avatar_url } className="rounded-circle" />
                        </div>
                      }
                      <div className="media-body mg-l-10">
                        <h6 className="mg-b-0">
                          { participant.full_name }
                          <a href={ Routes.dashboard_conversation_participant_path(conversation.id, participant.id) } data-method="delete" >
                            <span data-toggle="tooltip" title={ window.t("delete") } >
                              <i data-feather="delete"></i>
                            </span>
                          </a>
                        </h6>
                      </div>
                    </div>
                  ))}
                </div>
              }    
            </div>
          </div>
        </div>

        <div className="chat-content-footer">
          { this.state.subscriptionActive && 
            <ConversationMessageForm subscription={this.subscription} conversation={this.props.conversation}  ref="messageForm" />
          }  
        </div>
      </>
    )
  }
  
}

export default Conversation
