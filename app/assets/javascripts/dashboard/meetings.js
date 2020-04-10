$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/meetings") {
    var participantsField = $("select#meeting_participant_ids_").closest("div.row");
    var groupsField = $("select#meeting_group_ids_").closest("div.row");
    
    $("input[name='meeting[access_mode]']").on("click", function(){
      switch (this.value) {
        case 'for_pupils':
          participantsField.show();
          groupsField.hide(); 
          break;
        case 'for_groups':
          participantsField.hide();
          groupsField.show(); 
          break;
        default:
          participantsField.hide();
          groupsField.hide();
          break;
      }
    })
    
    if(action == "show") {
      var copy = $('#copy');
      var copyText = $('#copy').text();
      
      // Handle copy button.
      copy.on('click', function(){
        var inviteURL = $('#invite-url');
        inviteURL.select();

        var success = document.execCommand("copy");
        if (success) {
          inviteURL.blur();
          copy.addClass('btn-success');
          copy.html("<i class='fas fa-check'></i>" + copyText)
          setTimeout(function(){
            copy.removeClass('btn-success');
            copy.html("<i class='fas fa-copy'></i>" + copyText)
          }, 2000)
        }
      });
    }
  }
});