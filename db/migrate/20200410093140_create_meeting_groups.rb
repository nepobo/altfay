class CreateMeetingGroups < ActiveRecord::Migration[5.1]
  def change
    create_table :meeting_groups do |t|
      t.integer :meeting_id, null: false
      t.integer :user_group_id, null: false
    end
    add_index :meeting_groups, :meeting_id
    add_index :meeting_groups, :user_group_id
  end
end
