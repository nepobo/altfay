//$(document).on('turbolinks:load', function(){
//  var timerInput = $('#sms-code-timer');
//  var seconds = timerInput.data("seconds");
//  if (seconds > 0) {
//    $('.new-sms-code-request').hide()
//  } else {
//    timerInput.closest('small').hide()
//  };
//  var interval = setInterval(function() {
//    seconds = seconds - 1;
//
//    if (seconds === 0) {
//      $('.new-sms-code-request').fadeIn();
//      clearInterval(interval);
//      timerInput.closest('small').hide();
//    }
//    $('#sms-code-timer').text(seconds);
//
//  }, 1000); 
//})
