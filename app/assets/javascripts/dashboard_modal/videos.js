var controller = $("body").data('controller');
var action = $("body").data('action');

if ( ( controller == "dashboard/users/files" || 
       controller == "dashboard/users/time_stamps" ||
       controller == "dashboard/users/shared_files" || 
       controller == "dashboard/users/groups/files" || 
       controller == "dashboard/users/pupil_groups/files" ) 
   ) 
{
  $("#video").on('contextmenu', function(e) {
    e.preventDefault();
  });
  $("#videoTimeLineSelect").on("change", function(e) {
    $("input[type='submit']").click();
  });
};