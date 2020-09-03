ActiveAdmin.register Occupation do
  permit_params :title, :slug, :parent_id, :position,
                translations_attributes: [:id, :locale, :title, :_destroy]
  
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :parent
      f.input :slug
      f.input :position
    end
    f.inputs "Translated fields" do
      f.translated_inputs 'ignored title', switch_locale: false, default_locale: :ru do |t|
        t.input :title
      end
    end
    f.actions
  end
  
  controller do
    defaults finder: :find_by_slug
  end
end  
