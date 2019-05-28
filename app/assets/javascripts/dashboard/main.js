// Handle changing of settings tabs.
$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  // Only run on the main page.
  if (controller == "dashboard/main" && action == "index"){
    var cycleImages = function(){
      var images = $('.img-cycle img');
      var now = images.filter(':visible');
      var next = now.next().length ? now.next() : images.first();
      var speed = 1500;

      now.fadeOut(speed);
      next.fadeIn(speed);
    }

    $(function() {
      setInterval(cycleImages, 5000);
    });
  }
});
