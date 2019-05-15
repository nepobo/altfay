$(document).on('turbolinks:load', function(){ 
  var cleave = new Cleave('.phone-input', {
      phone: true,
      phoneRegionCode: 'RU'
  })
})  
