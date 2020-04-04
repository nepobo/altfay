ActiveAdmin.register Company do
  permit_params :name, :content_page_slug, :user_id
  
  filter :name
end  
