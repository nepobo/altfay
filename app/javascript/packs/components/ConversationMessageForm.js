import React, { Component } from 'react'
import { client } from './Client'
import mediumEditor from 'medium-editor/dist/js/medium-editor'
import 'medium-editor/dist/css/medium-editor.min.css'
import 'medium-editor/dist/css/themes/default.min.css'

class ConversationMessageForm extends Component {  
  
  state = {
    minTextLength: 0,
    editor: Object,
    editableContent: null
  }
  
  componentDidMount = () => {
    let _this = this;
            
    let editor = new mediumEditor("#conversation-text-editor", {
        placeholder: {
          text: window.t("chat.conversation.write_message"),
          hideOnClick: true
        },
        delay: 1000,
        targetBlank: true,
        toolbar: false,
        autoLink: true
    })
    
    document.addEventListener('keydown', this.keydownHandler)
    
    this.setState({ editor: editor })
  }
  
  keydownHandler = (e) => {
    if (e.keyCode===13 && e.ctrlKey) this.sendMessage()
  }

  componentWillUnmount() {
   document.removeEventListener('keydown', this.keydownHandler)
  }
          
  getContent() {
    return this.state.editor.getContent(0)
  }

  getSerializedContent() {
    return this.state.editor.serialize()
  }

  isValid() {
    let content = this.state.editor.getContent(0)
    if (content === "<p><br></p>") return false
    return content.length > this.state.minTextLength
  }

  reset() {
    return this.state.editor.setContent('', 0);
  }
  
  //loadContent = (content) => {
  //  this.setState({ editableContent: content })
  //}
  
  
  focus() {
    const element = document.getElementById('conversation-text-editor');
    element.focus();
  }
  
  sendMessage = (ev) => {
    if ( ev ) { ev.preventDefault() }
    if ( this.isValid() ) {
      this.props.subscription.perform('create_conversation_message', { message: this.getContent() });
    } else {
      this.focus();
      return false
    }
  }

  render() {
    
    return (
      <>
        <a href={ Routes.documents_dashboard_conversation_message_attachments_path(this.props.conversation.id) } data-toggle="tooltip" data-modal="true" title={ window.t("chat.conversation.add_file") } className="chat-plus">
          <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-plus"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
        </a>
        <div
          id="conversation-text-editor"
          className="conversation-text-editor form-control align-self-center bd-0"
          contentEditable
        />
        <nav>
          <a href="" onClick={(ev) => this.sendMessage(ev)} data-toggle="tooltip" title={ window.t("chat.conversation.send") } >
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="feather feather-send"><line x1="22" y1="2" x2="11" y2="13"></line><polygon points="22 2 15 22 11 13 2 9 22 2"></polygon></svg>
          </a>
        </nav> 
      </>
    )
  }
  
}

export default ConversationMessageForm
