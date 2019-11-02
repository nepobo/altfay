$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/meetings") {
    $("input#meeting_public").on("click", function(){
      if($(this).prop("checked") == true) {
        $("select#meeting_meeting_participants").closest("div.row").hide();
      } else {
        $("select#meeting_meeting_participants").closest("div.row").show();
      }
    })
  }
});
