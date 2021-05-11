var controller = $("body").data('controller');
var action = $("body").data('action');

if (controller == "recordings") {
  $('select#recording_visibility').on('change', function(e) {
    if (this.value === 'private') {
      $('#recordingFormUsers').show();
    } else {
      $('#recordingFormUsers').hide();
    }
  })
}