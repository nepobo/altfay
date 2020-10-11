ActiveAdmin.register Company::Subject do
  belongs_to :company
  
  permit_params :title
end  