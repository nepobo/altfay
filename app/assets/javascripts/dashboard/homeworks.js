$(document).ready(function() {
  var controller = $("body").data('controller');
  var action = $("body").data('action');
    
  if (controller == "dashboard/users/homeworks" || 
      controller == "dashboard/users/homeworks/submissions") {
    
    $("select[name='group_id']").on("change", function(){
      $(this).closest('form').submit()
      //var group_id = this.value;
      //var form = $(this).closest("form");
      //$.ajax({
      //  url: form.attr("action"),
      //  type: 'GET',
      //  data: {group_id: group_id},
      //  dataType: 'script',
      //  headers: {
      //    'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
      //  }
      //})
      //.done(function(data) { return true })
      //.fail(function(data) { return true })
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
  }  
})  