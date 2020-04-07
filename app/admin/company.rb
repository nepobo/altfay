ActiveAdmin.register Company do
  permit_params :name, :content_page_slug, :user_id
  
  filter :name
  
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :name
      f.input :content_page_slug
      f.input :admin, collection: User.where(company_id: object&.id)
    end
    f.actions
  end
end  
