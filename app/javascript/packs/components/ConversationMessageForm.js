import React, { Component } from 'react'
import ActionCable  from 'actioncable'
import { client } from './Client'

class ConversationMessageForm extends Component {  
  
  state = { }
  
  channelName = "ConversationChannel"
  
  componentDidMount() {
    let _this = this;
    
    let listener = {
      received(data) {
        switch(data.action) {
        case 'create_message':
          //_this.addNewMessage(data);
          //console.log(data)
          break
        }
        console.log("received, channel:" + _this.channelName, data)
      }
    };

    ActionCable.debugging = true
    window.cable = ActionCable.createConsumer("/cable")
    this.subscription = window.cable.subscriptions.create({ channel: this.channelName, conversation_id: 9 }, listener)
  }
  
  componentWillUnmount() {
    if (this.subscription) {
      setTimeout(() => {console.log('unsubscribed'); this.subscription.unsubscribe()}, 100);
    }
  }
  
  sendMessage = (ev) => {
    //if (this.refs.messageForm.isValid()) {
    //  const formData = this.refs.messageForm.getFormData();
	  // this.props.subscription.perform('create_conversation_message', formData);
    //  this.refs.messageForm.closeEmojiPicker();
    //  scroll.scrollToBottom({ containerId: "chatContainerElement" });
    //  this.refs.messageForm.focus();
    //} else {
    //  this.refs.messageForm.focus();
    //  return false
    //}
    ev.preventDefault()
    const formData = { message: "Hello this is a message" }
    this.subscription.perform('create_conversation_message', formData);
  }

  render() {
    
    return (
      <>
        <a href="" onClick={() => alert('hello!')} data-toggle="tooltip" title="Add File" className="chat-plus"><i data-feather="plus"></i></a>
        <input type="text" className="form-control align-self-center bd-0" placeholder="Message" />
        <nav>
          <a href="" onClick={(ev) => this.sendMessage(ev)} data-toggle="tooltip" title="send">
            <i data-feather="send"></i>
          </a>
        </nav> 
      </>
    )
  }
  
}

export default ConversationMessageForm
