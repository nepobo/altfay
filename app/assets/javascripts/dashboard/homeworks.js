$(document).ready(function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');
    
  if (controller == "dashboard/users/homeworks" || 
      controller == "dashboard/users/homeworks/submissions") {
    
    $("select[name='group_id']").on("change", function(){
      $(this).closest('form').submit()
    });
    
    $("select[name='subject_id']").on("change", function(){
      $(this).closest('form').submit()
    });
    
    $("input[type='search']").on("keyup", function(){
      $("select[name='group_id']").val('default');
      $("select[name='group_id']").selectpicker("refresh");
    });
    
    var triggerTabList = [].slice.call(document.querySelectorAll('#submissions-list-tab a'));
    triggerTabList.forEach(function (triggerEl) {
      var tabTrigger = new bootstrap.Tab(triggerEl);

      triggerEl.addEventListener('click', function (event) {
        event.preventDefault();
        tabTrigger.show();
      })
    });
  };
  
  if (controller == "dashboard/users/homeworks/submissions" || 
      controller == "dashboard/users/pupil_homeworks/submissions") {
    if ($('img.hws-image').length > 0) {
      $('img.hws-image').viewer();
    };  
  };        
})  