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