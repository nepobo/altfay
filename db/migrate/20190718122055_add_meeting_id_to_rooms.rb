class AddMeetingIdToRooms < ActiveRecord::Migration[5.1]
  def change
    add_column :rooms, :meeting_id, :integer
    add_index :rooms, :meeting_id
  end
end
