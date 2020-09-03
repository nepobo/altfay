ActiveAdmin.register Meeting do
  belongs_to :user, finder: :find_by_uid
  
  permit_params :name, :description, :start_time, :public, :settings
  
  index do
    selectable_column
    id_column
    column :owner
    column :name
    column :last_session
    column :created_at
    actions do |meeting|
      item "Записи", admin_user_meeting_recordings_path(meeting.owner, meeting), class: "member_link"
      item "Участники", admin_user_meeting_meeting_attendees_path(meeting.owner, meeting), class: "member_link"
    end
  end
  
  filter :name
  filter :owner
  
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :name
      f.input :description
      f.input :settings
      f.input :start_time
      f.input :public
    end
    f.actions
  end
  
  controller do
    defaults finder: :find_by_uid
  end
end  
