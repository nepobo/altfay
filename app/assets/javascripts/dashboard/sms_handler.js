$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "dashboard/password_resets" && action == "create" || 
      controller == "dashboard/account_activations" ){
    
    if ($("#resend-code").length) {
      function smsTimer() {
        var timeInterval = $("#timer").data("delay");
        $("#resend-code").hide();
        var counter = timeInterval;
        var interval = setIntervalWithTurbolinks(function() {
          counter = counter - 1;
          if (counter === 0) {
            $('#timer-container').hide();
            $("#resend-code").fadeIn();
            clearInterval(interval);
          }
          $('#timer').text(counter);
        }, 1000);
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
