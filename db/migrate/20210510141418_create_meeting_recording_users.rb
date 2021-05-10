class CreateMeetingRecordingUsers < ActiveRecord::Migration[5.1]
  def change
    create_table :meeting_recording_users do |t|
      t.integer :recording_id, null: false, index: true
      t.integer :user_id, null: false, index: true
      
      t.timestamps
    end
  end
end
