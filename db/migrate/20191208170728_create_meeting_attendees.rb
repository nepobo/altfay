class CreateMeetingAttendees < ActiveRecord::Migration[5.1]
  def change
    create_table :meeting_attendees do |t|
      t.integer :user_id, index: true
      t.integer :meeting_id, index: true
      t.timestamps
    end
  end
end
