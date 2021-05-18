var ready;

ready = function() {
  return $('.ckeditor').each(function() {
    return CKEDITOR.replace($(this).attr('id'));
  });
};

$(document).on('turbo:load', ready);

//$(document).on('page:load', ready);