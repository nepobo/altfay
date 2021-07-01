ActiveAdmin.register Rpush::Gcm::Notification do
  menu label: 'Push notifications'

  index do
    id_column
    column :notification
    column :data
    column :delivered_at
    column :failed_at
    column :error_description
    column :created_at
    actions
  end
end