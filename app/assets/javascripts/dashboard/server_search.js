$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');
  
  var search_input = $('[data-target~="search"]');
  
  search_input.on("input", function(){ 
    //keyup 
    // Retrieve the current search query
    var search_query = $(this).find(".form-control").val();
    var url = $(this).data("url") || window.location.pathname;

    $.ajax({
      url: url,
      type: 'GET',
      data: { search: search_query },
      dataType: 'script',
      headers: {
        'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
      }
    })
  });
});
