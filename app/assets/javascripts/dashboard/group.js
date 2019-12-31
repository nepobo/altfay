$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/users/members") {
    $("#deleteGroupMembersBtn").on("click", function(){
      $("form#deleteGroupMembersForm").submit();
    });
  }
});
