// Handle changing of settings tabs.
$(document).ready(function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if ( (controller == "users" && action == "edit") || 
       (controller == "users" && action == "update") ||
       (controller == "users/personal_pages" && action == "edit") ||
       (controller == "users/personal_pages" && action == "update") ||
       (controller == "meetings" && action == "show")  ) {
    var settingsButtons = $('.setting-btn');
    var settingsViews = $('.setting-view');

    settingsButtons.each(function(i, btn) {
      if(!$(btn).hasClass("active")){ $(settingsViews[i]).hide(); }
      $(btn).click(function(){
        $(btn).addClass("active");
        settingsViews.each(function(i, view){
          if($(view).attr("id") == $(btn).attr("id")){
            $(view).show();
          } else {
            $(settingsButtons[i]).removeClass("active");
            $(view).hide();1
          }
        });
      });
    });
  }
});
