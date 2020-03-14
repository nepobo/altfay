$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "dashboard/users/groups/members" || 
      controller == "dashboard/users/groups/documents" || 
      controller == "dashboard/users/groups/videos") {
    $("#deleteGroupContentBtn").on("click", function(){
      $("form#deleteGroupContentForm").submit();
    });
  }
  
  if (controller == "dashboard/users/groups/videos") {
    $("input[name='video_category_ids[]']").on("change", function(){
      var id = $(this).data("id");
      var isChecked = $(this).is(":checked");
      $(`input[data-parent='${id}']`).each(function(index) {
        if ( !$(this).is(":disabled") ) {
          $(this).prop('checked', isChecked);
          $(this).trigger("change");
        }  
      });
    });
    
    $("input[name='add_videos_modal_mode']").on("change", function(){
      var value = $(this).val();
      if (value === "categories") {
        $("input[name='video_category_ids[]']").closest('li').show();
        $("input[name='video_ids[]']").prop('checked', false);
        $("input[name='video_ids[]']").closest('li').hide();
      } else {
        $("input[name='video_category_ids[]']").prop('checked', false);
        $("input[name='video_category_ids[]']").closest('li').hide();
        $("input[name='video_ids[]']").closest('li').show();
      }
    });
  }      
});
