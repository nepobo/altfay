ActiveAdmin.register Occupation do
  permit_params :title, :slug, :parent_id
  
  controller do
    defaults finder: :find_by_slug
  end
end  
