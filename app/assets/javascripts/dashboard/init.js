$(document).on('turbolinks:load', function(){ 
  'use strict' 
  
  var controller = $("body").data('controller');
  var action = $("body").data('action');
  var showSidebar = $("body").data('sidebar');
  
  var currentLocale = $("body").data('locale');
  var country = "RU";
  if (currentLocale == "en") {
    country =  "US"
  } else {
    country = "RU"
  }
  
  $('[data-toggle="popover"]').popover({html: true});
  
  if ($("#updateTimeZoneModal").length > 0) {
    $("#updateTimeZoneModal").modal({
      show: true
    });
  };
  
  $('body').on('click', function (e) {
    if ($(e.target).data('toggle') !== 'popover'
        && $(e.target).parents('.popover.in').length === 0) { 
        $('[data-toggle="popover"]').popover('hide');
    }
  });
  
  var hideSidebar = function() {
    if(window.matchMedia('(max-width: 991px)').matches) {
      $('body').addClass('contact-content-show');
      $('body').removeClass('contact-content-visible');
      $('#contactContentHide').removeClass('d-none');
    }
  };
  
  if (controller == "dashboard/users/groups" && action == "show" || 
      controller == "dashboard/users/groups/members" && action == "index" || 
      controller == "dashboard/users/groups/documents" && action == "index" ||
      controller == "dashboard/users/groups/videos" && action == "index" ||
      controller == "dashboard/users/pupil_groups" && action == "show" || 
      controller == "dashboard/users/pupil_groups/files" && action == "index" || 
      controller == "dashboard/meetings" && action == "show" ||
      controller == "dashboard/users/documents" && action == "index" ||
      controller == "dashboard/recordings" && action == "index" ||
      controller == "dashboard/users/pupil_documents" && action == "index" ||
      controller == "dashboard/users" && action == "edit" || 
      controller == "dashboard/users/videos" && action == "index" && !showSidebar || 
      controller == "dashboard/users/pupil_videos" && action == "index" && !showSidebar ||
      controller == "dashboard/users/personal_pages" && action == "edit" && !showSidebar ||
      controller == "dashboard/users/files" && action == "index" && !showSidebar || 
      controller == "dashboard/users/folders" && action == "show" && !showSidebar ||
      controller == "dashboard/users/shared_files" && action == "index" && !showSidebar || 
      controller == "dashboard/users/shared_files" && action == "tutor_files" && !showSidebar ||
      controller == "dashboard/users/shared_folders" && action == "show" && !showSidebar ||
      controller == "dashboard/meetings" && action == "join" || 
      controller == "dashboard/meetings" && action == "index" && !showSidebar || 
      controller == "dashboard/users/homeworks" && action == "show" || 
      controller == "dashboard/companies/groups" && action == "show" || 
      controller == "dashboard/companies/groups/members" || 
      controller == "dashboard/companies/groups/subjects" || 
      controller == "dashboard/users/homeworks/submissions" ||
      controller == "dashboard/users/pupil_homeworks/submissions" || 
      controller == "dashboard/users/pupil_groups" && action == "join_meeting") {
    hideSidebar();
  };
  
  if (controller == "dashboard/users/conversations" && action == "show" && !showSidebar) {
    if(window.matchMedia('(max-width: 991px)').matches) {
      $('body').addClass('chat-content-show');
      $('body').removeClass('chat-content-visible');
      $('#chatContentClose').removeClass('d-none');
    }
    
    $('#chatContentClose').on('click touch', function(e){
      e.preventDefault();

      $('body').removeClass('chat-content-show');

      $('#mainMenuOpen').removeClass('d-none');
      $(this).addClass('d-none');
    });
  }
    
  $('.toast').toast('show');
  
  var phoneInput = document.querySelector('.phone-input');
  if (phoneInput) {
    var curCountry = $(".phone-input").data('country');
    var inputName = $(".phone-input").data('input');
    var scriptUrl = $(".phone-input").data('script');
    var country;
    if (curCountry) {
      country = curCountry
    } else {
      country = "ru"
    };
    window.intlTelInput(phoneInput, {
      preferredCountries: ["ru", "us"],
      autoPlaceholder: "aggressive",
      formatOnDisplay: true,
      separateDialCode: true,
      initialCountry: country,
      hiddenInput: inputName,
      geoIpLookup: function(success, failure) {
        $.get("https://api.ipdata.co?api-key=e1b3dac13fa0e600f84dcadd1963893ba4cb52af830964b0bc4f2c62", function() {}, "jsonp").always(function(resp) {
          var countryCode = (resp && resp.country_code) ? resp.country_code : "ru";
          success(countryCode);
        });
      },
      utilsScript: scriptUrl,
    });
  };
  
  $('#sidebarCollapse').on('click', function () {
    $('#sidebar').toggleClass('active');
  });

  $('select.multiselect').selectpicker();
  
  $('[data-toggle="tooltip"]').tooltip();

  // set active contact from list to show in desktop view by default
  //if(window.matchMedia('(min-width: 992px)').matches) {
  //  $('.contact-list .media:first-of-type').addClass('active');
  //}

  if ( $(".contact-sidebar-body").length > 0 ) {
    const contactSidebar = new PerfectScrollbar('.contact-sidebar-body', {
      suppressScrollX: true
    });
    $('.contact-navleft .nav-link').on('shown.bs.tab', function(e) {
      contactSidebar.update()
    });
  };
    
  if ( $(".contact-content-body").length > 0 ) {
    new PerfectScrollbar('.contact-content-body', {
      suppressScrollX: true
    });
  };  
  
  if ( $(".contact-content-sidebar").length > 0 ) {
    new PerfectScrollbar('.contact-content-sidebar', {
      suppressScrollX: true
    });
  };  

  // going back to contact list
  // for mobile interaction only
  $('#contactContentHide').on('click touch', function(e){
    e.preventDefault();

    $('body').removeClass('contact-content-show contact-options-show');
    //$('body').addClass('contact-content-visible');

    $('#mainMenuOpen').removeClass('d-none');
    $(this).addClass('d-none');
  });

  $("a[data-toggle='contactOptions']").on('click', function(e){
    e.preventDefault();
    $('body').toggleClass('contact-options-show');
  })
  
  $("a[data-toggle='mainContent']").on('click', function(e){
    e.preventDefault();
    hideSidebar();
  })
  
  $(window).resize(function(){
    $('body').removeClass('contact-options-show');
  })

  $.fn.datetimepicker.Constructor.Default = $.extend({}, $.fn.datetimepicker.Constructor.Default, {
      icons: {
          time: 'fa fa-clock',
          date: 'fa fa-calendar',
          up: 'fa fa-arrow-up',
          down: 'fa fa-arrow-down',
          previous: 'fa fa-chevron-left',
          next: 'fa fa-chevron-right',
          today: 'fa fa-calendar-check-o',
          clear: 'fa fa-trash',
          close: 'fa fa-times'
      },
      tooltips: {
          today: 'Перейти к дате',
          clear: 'Очистить',
          close: 'Закрыть',
          selectMonth: 'Выбрать месяц',
          prevMonth: 'Пред. месяц',
          nextMonth: 'След. месяц',
          selectYear: 'Выбрать год',
          prevYear: 'Пред. год',
          nextYear: 'След. год',
          selectDecade: 'Select Decade',
          prevDecade: 'Previous Decade',
          nextDecade: 'Next Decade',
          prevCentury: 'Previous Century',
          nextCentury: 'Next Century',
          pickHour: 'Выбрать час',
          incrementHour: 'Увеличить',
          decrementHour: 'Уменьшить',
          pickMinute: 'Выбрать минуты',
          incrementMinute: 'Увеличить',
          decrementMinute: 'Уменьшить',
          pickSecond: 'Pick Second',
          incrementSecond: 'Increment Second',
          decrementSecond: 'Decrement Second',
          togglePeriod: 'Toggle Period',
          selectTime: 'Указать время',
          selectDate: 'Указать дату'
      }
  });
  
  if (currentLocale == "ru") {
    $.fn.recurring_select.texts = {
      locale_iso_code: "ru",
      repeat: "Повторять",
      frequency: "Частота",
      daily: "Ежедневно",
      weekly: "Каждую неделю",
      monthly: "Каждый месяц",
      yearly: "Ежегодно",
      every: "Каждый(е)",
      days: "день/дня",
      weeks_on: "Неделя(и) по",
      months: "месяц(ы)",
      years: "год(ы)",
      first_day_of_week: 1,
      day_of_month: "День месяца",
      day_of_week: "День недели",
      cancel: "Отмена",
      ok: "OK",
      summary: "Расписание",
      days_first_letter: ["В", "П", "В", "С", "Ч", "П", "С"],
      order: ["1ый", "2ой", "3ий", "4ый", "5ый", "Последний"]
    }
  }

  $('#datetimepicker').datetimepicker({
    locale: currentLocale,
    defaultDate: moment("12-25-1995", "MM-DD-YYYY"),
  });

  $("#pupilVideoFilters select").on("change", function(){
    $(this).closest("form").submit();
  })
})
