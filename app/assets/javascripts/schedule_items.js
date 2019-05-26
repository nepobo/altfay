$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "schedule_items" && action == "index"){
    $("#userSchedule td").on('click', function(e) {
      send_create_schedule_item_request(this);
    })
  }  
});  

var send_create_schedule_item_request = function(elem){
  $.ajax({
    url: window.location.pathname,
    type: 'POST',
    data: {
      data: { schedule_item: { hour: 8 } }
    },
    dataType: 'json',
    headers: {
      //'Content-Type': 'application/x-www-form-urlencoded',
      'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
    }
  })  
  .done(function(data) {
    $(elem).addClass("selected");
  })
  .fail(function() {return false})
  
}
