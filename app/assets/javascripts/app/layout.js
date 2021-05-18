// Handle changing of settings tabs.
$(document).on('turbo:load', function() {
  
  if ( $('#subMenuMobile').length > 0 ) {
    var menuLink = $("a[href='#collapseSubMenu'] div");
    var link = $('#collapseSubMenu a.nav-link.active');
    menuLink.text(link.text());
  }
  
});
