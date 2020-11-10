var controller = $("body").data('controller');
var action = $("body").data('action');

if ( ( controller == "dashboard/users/videos" || 
       controller == "dashboard/users/time_stamps" || 
       controller == "dashboard/users/pupil_videos" ) 
   ) 
{
  $("#video").on('contextmenu', function(e) {
    e.preventDefault();
  });
  $("#videoTimeLineSelect").on("change", function(e) {
    $("input[type='submit']").click();
  });
};