App.chat = App.cable.subscriptions.create('ChatChannel', {
  // Called when the subscription is ready for use on the server
  connected: function() {},

  // Called when the subscription has been terminated by the server
  disconnected: function() {},

  // Called when there's incoming data on the websocket for this channel
  received: function(data) {
    console.log(data)
  },

  speak: function(message) {
    return this.perform('speak', { message: message });
  }
});
