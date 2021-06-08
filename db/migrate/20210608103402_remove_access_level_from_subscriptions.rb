class RemoveAccessLevelFromSubscriptions < ActiveRecord::Migration[6.0]
  def change
    remove_column :subscriptions, :access_level
  end
end
