$(document).on('turbo:load', function() {
  'use strict'

  // chat sidebar body scrollbar
  if ( $('.chat-sidebar-body').length > 0 ) {
    new PerfectScrollbar('.chat-sidebar-body', {
      suppressScrollX: true
    });
  }  

  // chat sidebar right scrollbar
  if ( $('.chat-sidebar-right').length > 0 ) {
    alert('hello');
    new PerfectScrollbar('.chat-sidebar-right', {
      suppressScrollX: true
    });
  };  

  function showChatContent() {
    $('#mainMenuOpen').addClass('d-none');
    $('#chatContentClose').removeClass('d-none');

    $('body').addClass('chat-content-show');
  };

  function hideChatContent() {
    $('#chatContentClose').addClass('d-none');
    $('#mainMenuOpen').removeClass('d-none');

    $('body').removeClass('chat-content-show');
  };

  $('#chatContentClose').on('click', function(e){
    e.preventDefault()
    hideChatContent();
  });

  // making sure navleft and sidebar are display when resizing to desktop
  $(window).resize(function(){
    if(window.matchMedia('(min-width: 992px)').matches) {
      $('.chat-navleft').removeClass('d-none');
      $('.chat-sidebar').removeClass('d-none');
    }
  });

});
