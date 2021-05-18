$(document).on('turbo:load', function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');
  
  if (controller == "users/conversations" && action == "show") {
    if ( $('#allChannels .nav-link.active').position() !== undefined ) {
      var elemTop = $('#allChannels .nav-link.active').position().top;
	    $('.chat-sidebar-body').animate({scrollTop: elemTop});
    } else {
	    $('.chat-sidebar-body').animate({scrollTop: '0'});
    } 
  };
    
});