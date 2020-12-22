$(document).ready(function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "dashboard/companies/groups" && action == "show" ||
      controller == "dashboard/companies/groups/members" && action == "index" ||
      controller == "dashboard/companies/groups/meetings" && action == "index" || 
      controller == "dashboard/companies/contacts" && action == "show" || 
      controller == "dashboard/users/groups" && action == "show" ||
      controller == "dashboard/users/groups/members" && action == "index" ||
      controller == "dashboard/users/groups/files" && action == "index") {
    var elemTop = $('.media.active').position().top;
	  $('.contact-sidebar-body').animate({scrollTop: elemTop});
  };
  
  if (controller == "dashboard/users/conversations" && action == "show") {
    if ( $('#allChannels .nav-link.active').position() !== undefined ) {
      var elemTop = $('#allChannels .nav-link.active').position().top;
	    $('.chat-sidebar-body').animate({scrollTop: elemTop});
    } else {
	    $('.chat-sidebar-body').animate({scrollTop: '0'});
    } 
  };
    
});