$(document).on('turbo:load', function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "pupil/transformation_courses" && action == "survey_form") {
    var datePattern = { date: true, delimiter: '.', datePattern: ['d', 'm', 'Y'] },
        timePattern = { time: true, timePattern: ['h', 'm'] },
        birthdateInput = new Cleave('#survey_birthdate', datePattern),
        motherBirthdateInput = new Cleave('#survey_mother_birthdate', datePattern),
        fatherBirthdateInput = new Cleave('#survey_father_birthdate', datePattern),
        birthtimeInput = new Cleave('#survey_birthtime', timePattern);
  }
  
});