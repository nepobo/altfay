class AddMeetingIdToUsers < ActiveRecord::Migration[5.1]
  def change
    add_column :users, :meeting_id, :integer
    add_index :users, :meeting_id
  end
end
