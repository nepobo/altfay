$(document).ready(function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "companies/groups" && action == "show" ||
      controller == "companies/groups/members" && action == "index" ||
      controller == "companies/groups/meetings" && action == "index" || 
      controller == "companies/contacts" && action == "show" || 
      controller == "users/groups" && action == "show" ||
      controller == "tutor/groups/members" && action == "index" ||
      controller == "tutor/groups/files" && action == "index") {
    var elemTop = $('.media.active').position().top;
	  $('.contact-sidebar-body').animate({scrollTop: elemTop});
  };
  
  if (controller == "users/conversations" && action == "show") {
    if ( $('#allChannels .nav-link.active').position() !== undefined ) {
      var elemTop = $('#allChannels .nav-link.active').position().top;
	    $('.chat-sidebar-body').animate({scrollTop: elemTop});
    } else {
	    $('.chat-sidebar-body').animate({scrollTop: '0'});
    } 
  };
    
});