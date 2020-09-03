var controller = $("body").data('controller');
var action = $("body").data('action');

if (controller == "dashboard/users/conversations" && action == "show") {
  var search_input = $("input[name='search']");
  var modal = $('#mainModal');
  
  //$(modal).on('shown.bs.modal', function () {
  //  search_input.val("");
  //  search_input.trigger("keyup");
  //});

  search_input.bind("keyup", function(){

    var search_query = search_input.val();
    var items_found = 0;
    var items = $(modal).find('li');
    
    items.each(function(){
      if($(this).find('text').text().toLowerCase().includes(search_query.toLowerCase())){
        items_found = items_found + 1;
        $(this).show();
      }
      else{
        $(this).hide();
      }
    });
  });
}
