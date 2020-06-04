$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/users/articles" && action == "index" ||
     controller == "dashboard/subscriptions" && action == "index" || 
     controller == "dashboard/users/tutors" && action == "index" ||
     controller == "dashboard/users/videos" && action == "index" ||
     controller == "dashboard/users/documents" && action == "index" ||
     controller == "dashboard/users/time_stamps" && action == "index" ||
     controller == "dashboard/users/pupil_videos" && action == "index" || 
     controller == "dashboard/users/groups" && action == "index" ||
     controller == "dashboard/users/groups/members" && action == "index" ||
     controller == "dashboard/users/groups/documents" && action == "index" ||
     controller == "dashboard/companies/subscriptions" && action == "index" || 
     controller == "dashboard/companies/employees" && action == "index" ||
     controller == "dashboard/users/pupil_documents" && action == "index" ||
     controller == "dashboard/users/contacts" && action == "index" ) {
    var search_input = $('#search_bar');

    search_input.bind("keyup", function(){
      // Retrieve the current search query
      var search_query = search_input.find(".form-control").val();

      $.ajax({
        url: window.location.pathname,
        type: 'GET',
        data: { search: search_query },
        dataType: 'script',
        headers: {
          'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
        }
      })
      //.done(function(data) { 
      //  if (controller == "dashboard/users/videos" && action == "index") {  
      //    categoryFilter = $("select#video_category_id");
      //    if (categoryFilter) {
      //      categoryFilter.val("");
      //    }
      //  }  
      //})
    });
  }
});
