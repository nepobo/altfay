$(document).ready(function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');
  
  var loader = function() {
    return '<div class="spinner-border text-primary" role="status"><span class="visually-hidden"></span></div>'
  }
    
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
  
  if (controller == "dashboard/users/homeworks/submissions") {
    $('#accordionSubmissions a').on('click', function(e){
      var userId = $(this).data('user');
      
      $('.collapse').each(function( index ) {
        if ( !( $(this).data('user') == userId ) ) {
          $(this).removeClass('show');  
        };  
      });
        
      $('#collapse' + userId + ' .card-body .timeline-group').html(loader())
      $('#collapse'+userId).toggleClass('show');
      
      if ( !$('#collapse'+userId).hasClass('show') ) { return false };
    });
  };        
})  