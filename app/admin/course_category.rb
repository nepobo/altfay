ActiveAdmin.register Course::Category do
  permit_params :slug, :position,
                translations_attributes: [:id, :locale, :name, :_destroy]
  
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :slug
      f.input :position
    end
    f.inputs "Translated fields" do
      f.translated_inputs 'Name', switch_locale: false, default_locale: :ru do |t|
        t.input :name
      end
    end
    f.actions
  end
  
  controller do
    defaults finder: :find_by_slug
  end
end  