$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');
  
  var search_input = $('#search_bar');
  var url = $('#search_bar').data("url") || window.location.pathname;

  search_input.bind("keyup", function(){
    // Retrieve the current search query
    var search_query = search_input.find(".form-control").val();

    $.ajax({
      url: url,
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
});
