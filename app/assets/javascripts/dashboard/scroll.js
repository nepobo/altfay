$(document).ready(function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "dashboard/companies/groups" && action == "show" ||
      controller == "dashboard/companies/groups/members" && action == "index" ||
      controller == "dashboard/companies/groups/meetings" && action == "index") {
    var elemTop = $('.media.active').position().top;
	  $('.contact-sidebar-body').animate({scrollTop: elemTop});
  };
    
});