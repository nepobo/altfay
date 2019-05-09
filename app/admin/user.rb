ActiveAdmin.register User do
  permit_params :room_id, :name, :username, :email, :social_uid,
                :accepted_terms, :email_verified, :language
  
  index do
    id_column
    column :name
    column :email
    column :created_at
    actions 
  end
  
  show do
    attributes_table do
      row :main_room
      row :name
      row :username
      row :email
      row :social_uid
      row :accepted_terms
      row :email_verified
      row :language
      row :created_at
      row :updated_at
    end
  end
  
  filter :email
  filter :name
    
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :main_room, :collection => f.resource.rooms
      f.input :name
      f.input :username
      f.input :email
      f.input :language
      f.input :accepted_terms
      f.input :email_verified
    end
    f.actions
  end
  
  controller do
    def find_resource
      User.where(uid: params[:id]).first!
    end
  end
end
