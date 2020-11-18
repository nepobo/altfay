$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/companies/groups/meetings" && action == "index"){
    
    $("#timetable").on("click", "table#schoolTimetable td", function(e) {
      if ($(this).hasClass('disabled')) { return false };
      if ($(this).hasClass('selected')) { return false };
      e.preventDefault();
      $("#newMeetingForm input#day").val($(this).data("day"));
      $("#newMeetingForm input#hour").val($(this).data("hour"));
      $("#newMeetingForm input#minutes").val($(this).data("minutes"));
      $("#newCompanyMeetingModal").modal();
    });
    
    $("#timetable").on("click", "table#schoolTimetable td button.close", function(e) {
      //e.preventDefault();
      if ($(this).hasClass('disabled')) { return false };
      $(this).addClass('disabled');
      var meetingId = $(this).attr("data-id");
      send_delete_meeting_request(meetingId)
    });
    
    var send_delete_meeting_request = function(meetingId) {
      var data = { meeting_id: meetingId },
          group = $("#timetable").data("group"),
          company = $("#timetable").data("company");
      $.ajax({
        url: Routes.dashboard_company_group_meeting_path(company, group, meetingId),
        type: 'DELETE',
        data: data,
        dataType: 'script',
        headers: {
          'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
        }
      })
    };
  }  
});


