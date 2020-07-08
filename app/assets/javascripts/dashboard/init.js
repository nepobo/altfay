$(document).on('turbolinks:load', function(){ 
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
      controller == "dashboard/meetings" && action == "show" ||
      controller == "dashboard/users/documents" && action == "index" ||
      controller == "dashboard/recordings" && action == "index" ||
      controller == "dashboard/users/pupil_documents" && action == "index" ||
      controller == "dashboard/users" && action == "edit" || 
      controller == "dashboard/users/videos" && action == "index" && !showSidebar || 
      controller == "dashboard/users/pupil_videos" && action == "index" && !showSidebar ||
      controller == "dashboard/users/personal_pages" && action == "edit" && !showSidebar ) {
    hideSidebar();
  };
  
  //var phoneInput = $('.phone-input');
  //if (phoneInput.length > 0) {
  //  var cleave = new Cleave('.phone-input', {
  //    phone: true,
  //    phoneRegionCode: country
  //  })
  //};
    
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
      country = "auto"
    };
    window.intlTelInput(phoneInput, {
      preferredCountries: ["ru", "us"],
      autoPlaceholder: "aggressive",
      formatOnDisplay: true,
      separateDialCode: true,
      initialCountry: country,
      hiddenInput: inputName,
      geoIpLookup: function(success, failure) {
        $.get("https://ipinfo.io", function() {}, "jsonp").always(function(resp) {
          var countryCode = (resp && resp.country) ? resp.country : "";
          success(countryCode);
        });
      },
      utilsScript: scriptUrl,
    });
  };
  
  $('#sidebarCollapse').on('click', function () {
    $('#sidebar').toggleClass('active');
  });

  //$('.sortable').sortable({
  //  update: function(e, ui) {
  //    $.ajax({
  //      url: $(this).data("url"),
  //      type: "PATCH",
  //      data: $(this).sortable('serialize'),
  //    });
  //  }
  //});

  //$(".alert" ).fadeOut(10000);
  //$(".alert").not(document.getElementById( "flash-consistent" )).delay(3000).slideUp(500, function(){
  //   $(".alert").alert('close');
  //});

  $('select.multiselect').selectpicker();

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
