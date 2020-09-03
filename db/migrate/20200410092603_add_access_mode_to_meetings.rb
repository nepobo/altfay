class AddAccessModeToMeetings < ActiveRecord::Migration[5.1]
  def change
    add_column :meetings, :access_mode, :integer, default: 0
    add_index :meetings, :access_mode
  end
end
