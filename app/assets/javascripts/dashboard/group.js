toggleDeleteGroupContentBtn = function() {
  if ( $("#groupVideos input[name='video_category_ids[]']:checked").length == 0 && 
       $("#groupVideos input[name='video_ids[]']:checked").length == 0 ) {
    $("#deleteGroupContentBtn").attr("disabled", true);     
  } else {
    $("#deleteGroupContentBtn").attr("disabled", false);  
  }      
};

$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if (controller == "dashboard/users/groups/members" || 
      controller == "dashboard/users/groups/documents" || 
      controller == "dashboard/users/groups/videos") {
    $("#deleteGroupContentBtn").on("click", function(e){
      e.preventDefault();
      if ( $("#groupContentList input:checkbox:checked").length == 0 ) {
        swal(window.t("group_content.error.select_category_or_video_you_want_to_delete"));
        return false;
      };  
      $("form#deleteGroupContentForm").submit();
    });
  }
  
  if ( controller == "dashboard/users/groups/videos" || 
       controller == "dashboard/users/groups/documents" ) {
    
    
    $("input[name='video_category_ids[]']").on("change", function(){
      var id = $(this).data("id");
      var isChecked = $(this).is(":checked");
      $(`input[data-parent='${id}']`).each(function(index) {
        if ( !$(this).data("added") == true ) { 
          $(this).prop('checked', isChecked);
          $(this).prop('disabled', isChecked);
          $(this).trigger("change");
        }  
      });
    });
    
    $("input[name='document_category_ids[]']").on("change", function(){
      var id = $(this).data("id");
      var isChecked = $(this).is(":checked");
      $(`input[data-parent='${id}']`).each(function(index) {
        if ( !$(this).data("added") == true  ) {
          $(this).prop('checked', isChecked);
          $(this).prop('disabled', isChecked);
          $(this).trigger("change");
        }  
      });
    });
    
    $("input[name='add_group_content_modal_mode']").on("change", function(){
      var url = $(this).data("url");
      $("#groupContent").html("<br/><div class='text-center'><div class='spinner-border text-primary' role='status'><span class='sr-only'>Loading...</span></div></div>");
      $.ajax({
        url: url,
        type: 'GET',
        dataType: 'script',
        headers: {
          'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
        }
      })
    });
  }      
});
