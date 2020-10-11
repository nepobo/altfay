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

      var recordings = $('#recordings').find('.file-recording');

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
  
  if (controller == "dashboard/users/groups/members" && action == "index" ||
      controller == "dashboard/companies/groups/members" && action == "index") {
    var search_input = $("input[name='search_group_member']");
    
    $('#addMembersModal').on('shown.bs.modal', function () {
      search_input.val("");
      search_input.trigger("keyup");
    })

    search_input.bind("keyup", function(){

      var search_query = search_input.val();
      var members_found = 0;
      var members = $('#addMembersModal').find('li');

      members.each(function(){
        if($(this).find('text').text().toLowerCase().includes(search_query.toLowerCase())){
          members_found = members_found + 1;
          $(this).show();
        }
        else{
          $(this).hide();
        }
      });
    });
  }
  
  if (controller == "dashboard/users/groups/videos" && action == "index" || 
      controller == "dashboard/users/groups/documents" && action == "index" ) {
    var search_input = $("input[name='search_category']");
    var modal;
    if (controller == "dashboard/users/groups/videos") {
      modal = $('#addGroupVideosModal');
    } else {
      modal = $('#addGroupDocumentsModal');
    };
    
    $(modal).on('shown.bs.modal', function () {
      search_input.val("");
      search_input.trigger("keyup");
    });

    search_input.bind("keyup", function(){

      var search_query = search_input.val();
      var categories_found = 0;
      var categories = $(modal).find('li');

      categories.each(function(){
        if($(this).find('text').text().toLowerCase().includes(search_query.toLowerCase())){
          categories_found = categories_found + 1;
          $(this).show();
        }
        else{
          $(this).hide();
        }
      });
    });
  }
  
  
});
