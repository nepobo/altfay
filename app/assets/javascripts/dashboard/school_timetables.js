$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/companies/groups/meetings" && action == "index"){
    
    $("table#schoolTimetable td").on("click", function(e) {
      $("#newCompanyMeetingModal").modal();
      e.preventDefault();
      $("#newMeetingForm input#day").val($(this).data("day"));
      $("#newMeetingForm input#hour").val($(this).data("hour"));
      $("#newMeetingForm input#minutes").val($(this).data("minutes"));
      //if ($(this).hasClass('disabled')) { return false };
      //var day = $(this).data("day");
      //var hour = $(this).data("hour");
      //var minutes = $(this).data("minutes");
      //var itemId = $(this).attr("data-id");
      //if ($(this).hasClass('selected') && itemId) {
      //  return false;
      //} else {
      //  send_create_schedule_item_request(day, hour, minutes);
      //}  
    });
    
    $("table#schoolTimetable td button.close").on("click", function(e) {
      //e.preventDefault();
      if ($(this).hasClass('disabled')) { return false };
      $(this).addClass('disabled');
      var itemId = $(this).attr("data-id");
      send_delete_schedule_item_request(itemId)
    });

  }  
});  

var send_create_schedule_item_request = function(day, hour, minutes){
  var start_date = getUrlVars()["start_date"];
  var data = { schedule_item: { hour: hour, day: day, minutes: minutes } };
  if (start_date) { data.start_date = start_date };
  $.ajax({
    url: window.location.pathname,
    type: 'POST',
    data: data,
    dataType: 'script',
    headers: {
      'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
    }
  })  
};

var send_delete_schedule_item_request = function(itemId) {
  var start_date = getUrlVars()["start_date"];
  var data = { schedule_item_id: itemId };
  if (start_date) { data.start_date = start_date };
  $.ajax({
    url: window.location.pathname,
    type: 'DELETE',
    data: data,
    dataType: 'script',
    headers: {
      'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
    }
  })
};
