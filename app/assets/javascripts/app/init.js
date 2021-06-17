$(document).on('turbo:load', function() {
  'use strict' 
  
  feather.replace();
  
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
  
  $('[data-toggle="popover"]').popover({ html: true });
  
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
    
  if (controller == "conversations" && action == "show" && !showSidebar) {
    if(window.matchMedia('(max-width: 991px)').matches) {
      $('body').addClass('chat-content-show');
      $('body').removeClass('chat-content-visible');
      $('#chatContentClose').removeClass('d-none');
      $('#mainMenuOpen').addClass('d-none');
    }
    
    $('#chatContentClose').on('click touch', function(e){
      e.preventDefault();

      $('body').removeClass('chat-content-show');

      $('#mainMenuOpen').removeClass('d-none');
      $(this).addClass('d-none');
    });
  };
    
  $('.toast').toast('show');
      
  $('#sidebarCollapse').on('click', function () {
    $('#sidebar').toggleClass('active');
  });

  $('select.multiselect').selectpicker();
  
  $('[data-toggle="tooltip"]').tooltip();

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

  $("a[data-toggle='mainContent']").on('click', function(e){
    e.preventDefault();
    //hideSidebar();
  });
  
  $(window).resize(function(){
    $('body').removeClass('contact-options-show');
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
  
});
