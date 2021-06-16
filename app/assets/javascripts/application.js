// This is a manifest file that'll be compiled into application.js, which will include all the files
// listed below.
//
// Any JavaScript/Coffee file within this directory, lib/assets/javascripts, vendor/assets/javascripts,
// or any plugin's vendor/assets/javascripts directory can be referenced here using a relative path.
//
// It's not advisable to add code directly here, but if you do, it'll appear at the bottom of the
// compiled file. JavaScript code in this file should be added after the last require_* statement.
//
// Read Sprockets README (https://github.com/rails/sprockets#sprockets-directives) for details
// about supported directives.
//
//= require rails-ujs
//= require jquery
//= require jquery.ba-throttle-debounce
//= require lib/bootstrap.bundle.min
//= require lib/feather.min
//= require lib/perfect-scrollbar.min
//= require cleave.min
//= require cleave-phone.ru
//= require cleave-phone.us
//= require intlTelInput
//= require moment
//= require moment-timezone-with-data
//= require tempusdominus-bootstrap-4
//= require toastr.min.js
//= require moment/ru.js
//= require sweetalert
//= require bootstrap-select
//= require bs-defaults-ru_RU
//= require js.cookie
//= require browser_timezone_rails/set_time_zone
//= require recurring_select
//= require js-routes
//= require viewer/viewer.min 
//= require viewer/jquery-viewer.min
//= require jquery-ui/widgets/sortable
//= require app_custom/sort
//= require dashforge/dashforge
//= require dashforge/dashforge.chat
//= require videojs/video.min 
//= require videojs/videojs-quality-selector.min
//= require helpers
//= require_tree ./app

$(function() {
  const modal_holder_selector = '#modal-holder';
  const modal_selector = '.modal';

  $(document).on('click', 'a[data-modal]', function() {
    const location = $(this).attr('href');
    $('.modal-backdrop').remove();
    $(this).disabled = true;
    // Load modal dialog from server
    $.get(
      location,
      data => { $(modal_holder_selector).html(data).find(modal_selector).modal().on('hide.bs.modal', function(e) {
                  var video = $(this).find('video')[0];
                  if ( video ) {
                    video.pause()
                  };
                  $('.modal-backdrop').remove();
                }) 
              }
    ).done(function() {
      $(document).off('focusin.modal');
    });
    return false;
  });

  $(document).on('ajax:success', 'form[data-modal]', function(event){
    const [data, _status, xhr] = event.detail;
    const url = xhr.getResponseHeader('Location');
    if (url) {
      // Redirect to url
      if (Turbo) {
        Turbo.visit(url);
      } else {
        window.location = url;
      }  
    } else {
      // Remove old modal backdrop
      $('.modal-backdrop').remove();
      // Update modal content
      const modal = $(data).find('body').html();
      $(modal_holder_selector).html(modal).find(modal_selector).modal();
    }

    return false;
  });

});
