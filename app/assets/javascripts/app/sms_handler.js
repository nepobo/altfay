$(document).on('turbo:load', function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "password_resets" && action == "verify_code" || 
      controller == "account_activations" && action == "verify_code"){
    
    if ($("#resend-code").length) {
      function smsTimer() {
        if (window.timerInterval) {
          clearInterval(window.timerInterval);
          delete window.timerInterval;
        };
        var timeInterval = $("#timer").data("delay");
        $("#resend-code").hide();
        var counter = timeInterval;
        var interval = setInterval(function() {
          counter = counter - 1;
          if (counter === 0) {
            $('#timer-container').hide();
            $("#resend-code").fadeIn();
            clearInterval(interval);
          };
          $('#timer').text(counter);
        }, 1000);
        window.timerInterval = interval
      };

      $(function() {
        smsTimer();
      });

      $("#resend-code").on("click", function (e) {
        e.preventDefault();
        var link = $("#resend-code").data("link");
        var phone = $("input#phone").val();
        $.ajax({
          url: link,
          type: 'POST',
          data: {phone: phone},
          dataType: 'json',
          headers: {
            'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
          }
        })
        .done(function(data) { 
          toastr.success(data.message);
          smsTimer();
          $('#timer-container').fadeIn();
        })
        .fail(function(data) { 
          toastr.error(data.responseJSON.message);
          smsTimer();
          $('#timer-container').fadeIn();
        })
      });
    }
    
  }

});    
