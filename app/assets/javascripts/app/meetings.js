$(document).on('turbo:load', function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action'); 
  
  if (controller == "companies/meetings" && action == "index") {
    $("form#companyMeetingsFilter select").on("change", function() {
      $("form#companyMeetingsFilter").submit();
    });
  };
  
  if (controller == "meetings" && action == "index") {
    if ($('#createHomeworkModal').length > 0) {
      $('#createHomeworkModal').modal();
    };
  };    
});