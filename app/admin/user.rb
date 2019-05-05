ActiveAdmin.register User do
  index do
    id_column
    column :name
    column :email
    column :created_at
    actions 
  end
  
  filter :email
  filter :name
  
  form do |f|
    f.semantic_errors 
    f.inputs         
    f.actions        
  end
  
  controller do
    def find_resource
      User.where(uid: params[:id]).first!
    end
  end
end
