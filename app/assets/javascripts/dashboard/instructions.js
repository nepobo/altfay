$(document).ready(function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');
    
  if (controller == "dashboard/users/instructions") {
    
    $("select[name='role_id']").on("change", function(){
      $(this).closest('form').submit();
    });

  };  
}) 