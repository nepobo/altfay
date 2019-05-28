$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/schedule_items" && action == "index"){
    $("#userSchedule td").on('click', function(e) {
      var day = $(this).data("day");
      var hour = $(this).data("hour");
      var itemId = $(this).attr("data-id");
      if ($(this).hasClass('selected') && itemId) {
        send_delete_schedule_item_request(this, itemId)
      } else {
        send_create_schedule_item_request(this, day, hour);
      }  
    })
  }  
});  

var send_create_schedule_item_request = function(elem, day, hour){
  $.ajax({
    url: window.location.pathname,
    type: 'POST',
    data: {
      schedule_item: { hour: hour, day: day }
    },
    dataType: 'json',
    headers: {
      'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
    }
  })  
  .done(function(data) {
    $(elem).attr("data-id", data["id"]);
    $(elem).addClass("selected");
  })
  .fail(function() {return false})  
}

var send_delete_schedule_item_request = function(elem, itemId) {
  $.ajax({
    url: window.location.pathname,
    type: 'DELETE',
    data: {
      schedule_item_id: itemId
    },
    dataType: 'json',
    headers: {
      'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
    }
  })  
  .done(function(data) {
    $(elem).removeAttr("data-id");
    $(elem).removeClass("selected");
  })
  .fail(function() {return false}) 
} 
