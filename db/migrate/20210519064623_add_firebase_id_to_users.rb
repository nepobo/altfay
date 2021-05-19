class AddFirebaseIdToUsers < ActiveRecord::Migration[5.1]
  def change
    add_column :users, :firebase_id, :string
    add_column :users, :app_registered_at, :datetime
  end
end
