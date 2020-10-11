// Handle client request to join when meeting starts.
$(document).on("turbolinks:load", function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "dashboard/meetings" && action == "join" || 
      controller == "dashboard/users/pupil_groups" && action == "join_meeting") {
    App.waiting = App.cable.subscriptions.create({
      channel: "WaitingChannel",
      uid: $("#meetingEvent").attr("meeting")
    }, {
      received: function(data){
        console.log(data)
        if (data.action = "started") {
          request_to_join_meeting();
        }
      }
    });
    console.log(App.waiting);
  }
  
  if (controller == "dashboard/meetings" && action == "show"){
    App.waiting = App.cable.subscriptions.create({
      channel: "WaitingChannel",
      uid: $("#meetingEvent").attr("meeting")
    }, {
      received: function(data){
        console.log(data)
        if(data.action = "started"){
          $("#not-started-conf-message").hide();
          $("#started-conf-message").show();
        }
      }
    });
    console.log(App.waiting);
  }
});

var join_attempts = 0;

var request_to_join_meeting = function(){
  $.ajax({
    url: window.location.pathname,
    type: 'POST',
    headers: {
      'Content-Type': 'application/x-www-form-urlencoded',
      'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
    },
    success: function(){
      // Enqueue another trial just incase they didn't actually join.
      if (join_attempts < 4) { setTimeout(request_to_join_meeting, 10000); }
      join_attempts++;
    }
  });
}
