
$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');
    
  if ( controller == "dashboard/users/videos" && action == "index" ) {
    $("form#videoFiltersForm").on("change", function(e) {
      $.ajax({
        url: $(this).attr("action"),
        type: 'GET',
        data: $(this).serialize(),
        dataType: 'script',
        headers: {
          'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
        }
      })
      .done(function(data) {
      })
    }); 
    
    $("form#videoFiltersForm input#search").on("keyup", function(e) {
      $.ajax({
        url: $(this).closest("form").attr("action"),
        type: 'GET',
        data: $(this).closest("form").serialize(),
        dataType: 'script',
        headers: {
          'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
        }
      })
    })  
  }  
        
});
