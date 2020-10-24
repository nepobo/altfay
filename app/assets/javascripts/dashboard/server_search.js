$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');
  
  var search_input = $('[data-target~="search"]');
  
  function search(element) { 
    //keyup 
    // Retrieve the current search query
    var search_query = $(element).find(".form-control").val();
    var url = $(element).data("url") || window.location.pathname;
    
    $('[data-content~="searchable"]').html("<div class='row'><div class='col-12 text-center'><div class='spinner-border text-primary' role='status'><span class='sr-only'>Loading...</span></div></div></div>");
    
    $.ajax({
      url: url,
      type: 'GET',
      data: { search: search_query },
      dataType: 'script',
      headers: {
        'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
      }
    })
  };
  
  search_input.on("input", $.debounce(500, function(){
    search(this)
  }));
});