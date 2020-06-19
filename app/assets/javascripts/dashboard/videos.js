
$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');
  
  if ( controller == "dashboard/users/videos" && action == "index" ) {
    $("#videoCategoryFilter select#video_category_id").on("change", function(e) {
      var form = this.closest("form");
      var category = this.value;
      $.ajax({
        url: $("form").attr("action"),
        type: 'GET',
        data: {category: category},
        dataType: 'script',
        headers: {
          'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
        }
      })
      .done(function(data) { 
        searchForm = $("#search_bar input[type='text']");
        if (searchForm) {
          searchForm.val("");
        }
      })
    })  
  }  
      
  if ((controller == "dashboard/users/pupil_videos" || controller == "dashboard/users/videos") && action == "show") {
    $("#videoTimeLineSelect").on("change", function(e) {
      this.closest("form").submit();
    })  
  };
  
});
