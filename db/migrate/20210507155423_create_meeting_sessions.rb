class CreateMeetingSessions < ActiveRecord::Migration[5.1]
  def change
    create_table :meeting_sessions do |t|
      t.integer :meeting_id, null: false, index: true
      t.string :bbb_meeting_id, null: false
      t.string :bbb_internal_meeting_id
      t.timestamps
    end
    
    add_column :meeting_attendees, :session_id, :integer
  end
end
