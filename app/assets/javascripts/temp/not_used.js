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
  locale: currentLocale,
  defaultDate: moment("12-25-1995", "MM-DD-YYYY"),
});