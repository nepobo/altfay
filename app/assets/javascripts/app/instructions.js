$(document).on('turbo:load', function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');
    
  if (controller == "instructions") {
    
    $("select[name='role_id']").on("change", function(){
      $(this).closest('form').submit();
    });

  };  
}) 