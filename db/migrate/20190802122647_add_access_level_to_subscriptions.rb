class AddAccessLevelToSubscriptions < ActiveRecord::Migration[5.1]
  def change
    add_column :subscriptions, :access_level, :integer, default: 0
  end
end
