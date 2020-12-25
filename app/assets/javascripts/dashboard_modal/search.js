var controller = $("body").data('controller');
var action = $("body").data('action');

if (controller == "dashboard/users/conversations" && action == "show" || 
    controller == "dashboard/users/files" || 
    controller == "dashboard/users/folders" ||
    controller == "dashboard/companies/groups/members" || 
    controller == "dashboard/users/groups/members" ||
    controller == "dashboard/users/homeworks") {
      
  var modal_search_input = $("#mainModal input[name='search']");
  var modal = $('#mainModal');
  
  modal_search_input.bind("keyup", function(){
    var search_query = modal_search_input.val();
    var items_found = 0;
    var items = $(modal).find('li');
    
    items.each(function(){
      if ($(this).find('text').text().toLowerCase().includes(search_query.toLowerCase())) {
        items_found = items_found + 1;
        $(this).show();
      }
      else{
        $(this).hide();
      }
    });
  });
};
