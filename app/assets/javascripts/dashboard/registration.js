$(document).on('turbolinks:load', function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "dashboard/school_registrations") {
    $("input[name='school_registration[company_role]']").on("change", function(){
      var role = this.value;

      if ( role === 'pupil' ) {
        $("#schoolGroupSelector").removeClass('d-none');
        $("#schoolSubjectsSelector").addClass('d-none');
      } else {
        $("#schoolGroupSelector").addClass('d-none');
        $("#schoolSubjectsSelector").removeClass('d-none');
      };
    });
  }
});


