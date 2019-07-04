ActiveAdmin.register User do
  permit_params :room_id, :first_name, :last_name, :username, :email, :social_uid,
                :accepted_terms, :phone_verified, occupation_ids: []
  
  index do
    id_column
    column :first_name
    column :last_name
    column :phone
    column :email
    column :tutor?
    column :created_at
    actions do |user|
      item "Rooms", admin_user_rooms_path(user), class: "member_link"
    end
  end
  
  show do
    attributes_table do
      row 'main room' do
        user.main_room.name
      end  
      row :first_name
      row :last_name
      row :phone
      row :email
      row :occupation_ids do |user|
        user.occupations.map(&:title).join(', ')
      end  
      row :accepted_terms
      row :phone_verified
      row :created_at
      row :updated_at
    end
  end
  
  filter :phone
  filter :email
  filter :first_name
  filter :last_name
    
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :main_room, :collection => f.resource.rooms
      f.input :first_name
      f.input :last_name
      f.input :phone
      f.input :email
      f.input :occupation_ids, as: :check_boxes, collection: Occupation.all
      f.input :accepted_terms
      f.input :phone_verified
    end
    f.actions
  end
  
  controller do
    defaults finder: :find_by_uid
  end
end
