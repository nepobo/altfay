class CreateMeetingRecordings < ActiveRecord::Migration[5.1]
  def change
    create_table :meeting_recordings do |t|
      t.integer :user_id, null: false, index: true
      t.integer :meeting_id, null: false, index: true
      t.integer :session_id, null: false, index: true
      t.string :bbb_meeting_id, null: false
      t.string :bbb_recording_id, null: false
      t.string :name
      t.string :url
      t.datetime :start_time
      t.integer :visibility, default: 0
      
      t.timestamps
    end
  end
end
