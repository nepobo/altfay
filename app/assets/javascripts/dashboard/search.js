$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/meetings" && action == "show" || controller == "dashboard/recordings" && action == "index"){
    var search_input = $('#search_bar');

    search_input.bind("keyup", function(){

      // Retrieve the current search query
      var search_query = search_input.find(".form-control").val();

      //Search for recordings and display them based on name match
      var recordings_found = 0;

      var recordings = $('#recording-table').find('tr');

      recordings.each(function(){
        if($(this).find('text').text().toLowerCase().includes(search_query.toLowerCase())){
          recordings_found = recordings_found + 1;
          $(this).show();
        }
        else{
          $(this).hide();
        }
      });

      // Show "No recordings match your search" if no recordings found
      if(recordings_found === 0){
        $('#no_recordings_found').show();
      }
      else{
        $('#no_recordings_found').hide();
      }
    });
  }
});
