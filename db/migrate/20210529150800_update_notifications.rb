class UpdateNotifications < ActiveRecord::Migration[6.0]
  def change
    rename_column :notifications, :notificatable_type, :source_type
    rename_column :notifications, :notificatable_id, :source_id
    add_column :notifications, :originator_id, :integer
    add_column :notifications, :topic, :integer, default: 0 
  end
end
