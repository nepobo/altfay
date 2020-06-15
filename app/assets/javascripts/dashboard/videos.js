
$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');
  
  if ( controller == "dashboard/users/videos" && action == "index" ) {
    //$("#videoCategoryFilter select#video_category_id").on("change", function(e) {
    //  this.closest("form").submit();
      //var form = this.closest("form");
      //$.ajax({
      //  url: $("form").attr("action"),
      //  type: 'GET',
      //  data: form.serialize(),
      //  dataType: 'script',
      //  headers: {
      //    'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
      //  }
      //})
      //.done(function(data) { 
      //  searchForm = $("#search_bar input[type='text']");
      //  if (searchForm) {
      //    searchForm.val("");
      //  }
      //})
    //});
    
    //$("select#per_page").on("change", function(e) {
    //  this.closest("form").submit();
      //var form = this.closest("form");
      //$.ajax({
      //  url: $(form).attr("action"),
      //  type: 'GET',
      //  data: $(form).serialize(),
      //  dataType: 'script',
      //  headers: {
      //    'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
      //  }
      //})
      //.done(function(data) {
      //})
    //});
    
    $("form#videoFiltersForm").on("change", function(e) {
      $.ajax({
        url: $(this).attr("action"),
        type: 'GET',
        data: $(this).serialize(),
        dataType: 'script',
        headers: {
          'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
        }
      })
      .done(function(data) {
      })
    }); 
    
    $("form#videoFiltersForm input#search").on("keyup", function(e) {
      $.ajax({
        url: $(this).closest("form").attr("action"),
        type: 'GET',
        data: $(this).closest("form").serialize(),
        dataType: 'script',
        headers: {
          'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
        }
      })
      .done(function(data) {
      })
    });
  }
    
    
  if ( ( controller == "dashboard/users/videos" || 
         controller == "dashboard/users/time_stamps" || 
         controller == "dashboard/users/pupil_videos" ) && 
         action == "show"
     ) 
  {
    $("#video").on('contextmenu', function(e) {
      e.preventDefault();
    });
  };
  
  if ((controller == "dashboard/users/pupil_videos" || controller == "dashboard/users/videos") && action == "show") {
    $("#videoTimeLineSelect").on("change", function(e) {
      this.closest("form").submit();
    })  
  };
  
  if (controller == "dashboard/users/videos" && (action == "new" || action == "create" || action == "edit") || 
      controller == "dashboard/users/documents" && (action == "new" || action == "create" || action == "edit")) {
    var upload          = null;
    var uploadIsRunning = false;
    var toggleBtn       = document.querySelector("#toggle-btn");
    var resumeCheckbox  = document.querySelector("#resume");
    var input           = document.querySelector("input[type=file]");
    var progress        = document.querySelector(".progress");
    var progressBar     = progress.querySelector(".progress-bar");
    var alertBox        = document.querySelector("#support-alert");
    var uploadList      = document.querySelector("#upload-list");
    var submitBtn       = document.querySelector("input[type=submit]");
    var maxFileSize     = $("#uploadForm").data("filesize");
    
    function bytesToGbytes(bytes) {
      return Math.fround(bytes / Math.pow(1024, 3), 2);
    } 

    if (!tus.isSupported) {
      alertBox.classList.remove("hidden");
    }

    if (!toggleBtn) {
      throw new Error("Toggle button not found on this page. Aborting upload-demo. ");
    }

    toggleBtn.addEventListener("click", function (e) {
      e.preventDefault();

      if (upload) {
        if (uploadIsRunning) {
          upload.abort();
          toggleBtn.textContent = "resume upload";
          uploadIsRunning = false;
        } else {
          upload.start();
          toggleBtn.textContent = "pause upload";
          uploadIsRunning = true;
        }
      } else {
        if (input.files.length > 0) {
          startUpload();
        } else {
          input.click();
        }
      }
    });

    input.addEventListener("change", startUpload);

    function startUpload() {
      var file = input.files[0];
      // Only continue if a file has actually been selected.
      // IE will trigger a change event even if we reset the input element
      // using reset() and we do not want to blow up later.
      
      if (!file) {
        return;
      }
      
      if (bytesToGbytes(file.size) > maxFileSize) {
        swal(window.t("document.error.file_size_is_too_large") + ` ${maxFileSize} GB`);
        input.value = "";
        return;
      } 
      
      submitBtn.disabled = true;

      var endpoint = $('#uploadForm').data('endpoint');
      var userId = $('#uploadForm').data('user');
      var chunkSize = 5*1024*1024;
      if (isNaN(chunkSize)) {
        chunkSize = Infinity;
      }

      toggleBtn.textContent = "pause upload";
      $(".progress").show();

      var options = {
        endpoint: endpoint,
        //resume  : !resumeCheckbox.checked,
        chunkSize: chunkSize,
        retryDelays: [0, 1000, 3000, 5000],
        metadata: {
          filename: file.name,
          filetype: file.type,
          user_id: userId
        },
        headers: {
          //'Authorization': '12345'
        },
        onError : function (error) {
          if (error.originalRequest) {
            if (window.confirm(window.t("document.error.upload_error") + ": " + error + "\n" + window.t("document.error.do_you_want_to_continue"))) {
              upload.start();
              uploadIsRunning = true;
              return;
            }
          } else {
            window.alert(window.t("document.error.upload_error") + ": " + error);
          }
          
          reset();
        },
        onProgress: function (bytesUploaded, bytesTotal) {
          var percentage = (bytesUploaded / bytesTotal * 100).toFixed(2);
          progressBar.style.width = percentage + "%";
          console.log(bytesUploaded, bytesTotal, percentage + "%");
        },
        onSuccess: function () {
          var anchor = document.createElement("a");
          anchor.textContent = upload.file.name + " (" + upload.file.size + " bytes)";
          anchor.href = upload.url;
          anchor.className = "";
          uploadList.appendChild(anchor);
          //submitBtn.removeAttribute("disabled");
          if (controller == "dashboard/users/videos") {
            $("input[name='video[file_orig_name]']").val(upload.file.name);
            $("input[name='video[file_url]']").val(upload.url);
            $("input[name='video[file_type]']").val(upload.file.type);
          };
          if (controller == "dashboard/users/documents") {
            $("input[name='document[file_orig_name]']").val(upload.file.name);
            $("input[name='document[file_url]']").val(upload.url);
            $("input[name='document[file_type]']").val(upload.file.type);
            $("input[name='document[file_size]']").val(upload.file.size);
          };
          //console.log(upload);
          reset();
        }
      };

      upload = new tus.Upload(file, options);
      upload.start();
      uploadIsRunning = true;
    }

    function reset() {
      input.value = "";
      toggleBtn.textContent = "start upload";
      upload = null;
      uploadIsRunning = false;
      submitBtn.disabled = false;
    }
    
  }  
  
});
