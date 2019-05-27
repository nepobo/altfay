$(document).on('turbolinks:load', function(){
  var controller = $("body").data('controller');
  var action = $("body").data('action');

  // Only run on the pages page.
  if (controller == "pages" && action == "index"){
    const editor = grapesjs.init({
      container: '#gjs',
      fromElement: 0,
      clearOnRender: true,
      width: 'auto', 
      plugins: ['gjs-preset-webpage'],
      pluginsOpts: {
        'gjs-preset-webpage': {
          // options
        }
      }
    });
  }

});    
