$(document).on('turbolinks:load', function(){ 
  var phoneInput = $('.phone-input');
  if (phoneInput.length > 0) {
    var cleave = new Cleave('.phone-input', {
      phone: true,
      phoneRegionCode: 'RU'
    })
  };
  
  $('select.multiselect').selectpicker();
})  
