var controller = $("body").data('controller');
var action = $("body").data('action');

if ( ( controller == "users/files" || 
       controller == "users/time_stamps" ||
       controller == "users/shared_files" || 
       controller == "tutor/groups/files" || 
       controller == "users/pupil_groups/files" ) 
   ) 
{
  $("#video").on('contextmenu', function(e) {
    e.preventDefault();
  });
  $("#videoTimeLineSelect").on("change", function(e) {
    $("input[type='submit']").click();
  });
};