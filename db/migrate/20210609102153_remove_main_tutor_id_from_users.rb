class RemoveMainTutorIdFromUsers < ActiveRecord::Migration[6.0]
  def change
    remove_column :users, :main_tutor_id
    remove_column :users, :interface
    remove_column :users, :meeting_id
    remove_column :users, :image
    remove_column :users, :social_uid
    remove_column :users, :name
    remove_column :users, :provider
    remove_column :users, :room_id
  end
end
