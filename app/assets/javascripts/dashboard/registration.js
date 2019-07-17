$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/registrations" && (action == "new" || action == "create")) {
    showTutorRegForm = function() {
      $("#registration-fields").show();
      $("#occupation-field").show();
    };
    showPupilRegForm = function() {
      $("#registration-fields").show();
      $("#occupation-field").hide();
    };
    
    var role = $("input[name='registration[role]']:checked").val();
    console.log(role);
    if (role && role === "tutor") {
      showTutorRegForm();
    } else if (role && role === "pupil") {
      showPupilRegForm() 
    } else {  
      $("#registration-fields").hide();
    };    
    
    $("input[name='registration[role]']").on("change", function(e) {
      if (this.value === "tutor") {
        showTutorRegForm();
      } else {
        showPupilRegForm();
      }
    });
  }
});    
