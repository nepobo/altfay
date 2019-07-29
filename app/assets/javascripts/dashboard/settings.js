// Handle changing of settings tabs.
$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if ( (controller == "dashboard/users" && action == "edit") || 
       (controller == "dashboard/users" && action == "update") ||
       (controller == "dashboard/users/personal_pages" && action == "edit") ||
       (controller == "dashboard/users/personal_pages" && action == "update") ||
       (controller == "dashboard/meetings" && action == "show")  ) {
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
