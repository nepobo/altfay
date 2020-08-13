
$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');
  
  if ( controller == "dashboard/users/videos" && action == "index" ) {
    //$("#videoCategoryFilter select#video_category_id").on("change", function(e) {
    //  this.closest("form").submit();
      //var form = this.closest("form");
      //$.ajax({
      //  url: $("form").attr("action"),
      //  type: 'GET',
      //  data: form.serialize(),
      //  dataType: 'script',
      //  headers: {
      //    'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
      //  }
      //})
      //.done(function(data) { 
      //  searchForm = $("#search_bar input[type='text']");
      //  if (searchForm) {
      //    searchForm.val("");
      //  }
      //})
    //});
    
    //$("select#per_page").on("change", function(e) {
    //  this.closest("form").submit();
      //var form = this.closest("form");
      //$.ajax({
      //  url: $(form).attr("action"),
      //  type: 'GET',
      //  data: $(form).serialize(),
      //  dataType: 'script',
      //  headers: {
      //    'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
      //  }
      //})
      //.done(function(data) {
      //})
    //});
    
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
