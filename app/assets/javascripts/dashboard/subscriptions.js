$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  if(controller == "dashboard/users/subscriptions" && action == "index" ){
    $("select#subscription_access_level").on("change", function(){
      var access_level = this.value;
      var form = this.closest("form");
      $.ajax({
        url: $("form").attr("action"),
        type: 'PUT',
        data: {access_level: access_level},
        dataType: 'json',
        headers: {
          'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
        }
      })
      .done(function(data) { return true })
      .fail(function(data) { swal("", data.error_message, "error") })
    })
  }
});
