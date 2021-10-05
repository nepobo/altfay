var participantsField = $("select#meeting_participant_ids_").closest("div.row");
var groupsField = $("select#meeting_group_ids_").closest("div.row");

$("input[name='meeting[access_mode]']").on("change", function(){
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
});

$('select.multiselect').selectpicker();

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

$("#meeting_recurring").on('input change focus', function () {
  if ($("#meeting_recurring").val() != "null") $('#end_date_block').show()
  else  $('#end_date_block').hide();
});

$("#new_meeting").on('submit', function () {
  // start_time = new Date($('#meeting_start_time_1i').val(),$('#meeting_start_time_2i').val()-1, $('#meeting_start_time_3i').val());
  // end_time = new Date($('#meeting_end_date_1i').val(),$('#meeting_end_date_2i').val()-1,$('#meeting_end_date_3i').val());
  // if ( $('#end_date_block').is(':visible') && (start_time > end_time)) {
  //   alert("Дата начала не может быть позже даты окончания");}
  /*if ($("#meeting_recurring").val() != "null") $('#end_date_block').show()
  else  $('#end_date_block').hide();*/
});