class CreateUserGroupSubscriptions < ActiveRecord::Migration[5.1]
  def change
    create_table :user_group_subscriptions do |t|
      t.integer :subscription_id, index: true
      t.integer :user_group_id, index: true
      t.timestamps
    end
  end
end
