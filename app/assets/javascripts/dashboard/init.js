$(document).on('turbolinks:load', function(){ 
  var phoneInput = $('.phone-input');
  if (phoneInput.length > 0) {
    var cleave = new Cleave('.phone-input', {
      phone: true,
      phoneRegionCode: 'RU'
    })
  };
  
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
  
  $('#datetimepicker').datetimepicker({
    locale: 'ru',
    defaultDate: moment("12-25-1995", "MM-DD-YYYY"),
  });
})  
