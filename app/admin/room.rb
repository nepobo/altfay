ActiveAdmin.register Room do
  belongs_to :user, finder: :find_by_uid
  
  permit_params :name, :room_settings, :moderator_pw, :attendee_pw
  
  index do
    selectable_column
    id_column
    column :owner
    column :name
    column :uid
    column :sessions
    column :last_session
    column :created_at
    actions do |room|
      item "Recordings", admin_user_room_recordings_path(room.owner, room), class: "member_link"
    end
  end
  
  filter :name
  filter :uid
  
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :name
      f.input :room_settings
      f.input :moderator_pw
      f.input :attendee_pw
    end
    f.actions
  end
  
  controller do
    defaults finder: :find_by_uid
  end
end  
