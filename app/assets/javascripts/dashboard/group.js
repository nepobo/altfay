$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/users/groups/members" || 
      controller == "dashboard/users/groups/documents" || 
      controller == "dashboard/users/groups/videos") {
    $("#deleteGroupMembersBtn").on("click", function(){
      $("form#deleteGroupMembersForm").submit();
    });
    $("#deleteGroupDocumentsBtn").on("click", function(){
      $("form#deleteGroupDocumentsForm").submit();
    });
  }
});
