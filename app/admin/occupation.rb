ActiveAdmin.register Occupation do
  permit_params :title, :slug
  
  controller do
    defaults finder: :find_by_slug
  end
end  
