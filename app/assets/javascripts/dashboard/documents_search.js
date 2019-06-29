$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/users/documents" && action == "index" ){
    var search_input = $('#search_bar');

    search_input.bind("keyup", function(){

      // Retrieve the current search query
      var search_query = search_input.find(".form-control").val();

      //Search for recordings and display them based on name match
      var documents_found = 0;

      var documents = $('#documents-table').find('tr');

      documents.each(function(){
        if($(this).find('text').text().toLowerCase().includes(search_query.toLowerCase())){
          documents_found = documents_found + 1;
          $(this).show();
        }
        else{
          $(this).hide();
        }
      });

      // Show "No recordings match your search" if no recordings found
      if(documents_found === 0){
        $('#no_documents_found').show();
      }
      else{
        $('#no_documents_found').hide();
      }
    });
  }
});
