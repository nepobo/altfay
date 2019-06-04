// Handle changing of settings tabs.
$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  // Only run on the settings page.
  if ((controller == "dashboard/users" && action == "edit") || (controller == "dashboard/users" && action == "update")){
    var settingsButtons = $('.setting-btn');
    var settingsViews = $('.setting-view');

    settingsButtons.each(function(i, btn) {
      if(!$(btn).hasClass("active")){ $(settingsViews[i]).hide(); }
      $(btn).click(function(){
        console.log($(btn))
        $(btn).addClass("active");
        settingsViews.each(function(i, view){
          if($(view).attr("id") == $(btn).attr("id")){
            $(view).show();
          } else {
            $(settingsButtons[i]).removeClass("active");
            $(view).hide();
          }
        });
      });
    });
  }
});
