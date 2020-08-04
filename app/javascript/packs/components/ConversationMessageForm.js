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
        <a href={ Routes.documents_dashboard_conversation_message_attachments_path(this.props.conversation.id) } data-toggle="tooltip" data-modal="true" title={ window.t("chat.conversation.add_file") } className="chat-plus"><i data-feather="plus"></i></a>
        <div
          id="conversation-text-editor"
          className="conversation-text-editor form-control align-self-center bd-0"
          contentEditable
        />
        <nav>
          <a href="" onClick={(ev) => this.sendMessage(ev)} data-toggle="tooltip" title={ window.t("chat.conversation.send") } >
            <i data-feather="send"></i>
          </a>
        </nav> 
      </>
    )
  }
  
}

export default ConversationMessageForm
