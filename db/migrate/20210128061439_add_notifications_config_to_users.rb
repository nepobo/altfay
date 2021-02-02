class AddNotificationsConfigToUsers < ActiveRecord::Migration[5.1]
  def change
    add_column :users, :notifications_config, :integer, default: 0, null: false
  end
end
