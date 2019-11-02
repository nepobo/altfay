class CreateMeetingParticipants < ActiveRecord::Migration[5.1]
  def change
    create_table :meeting_participants do |t|
      t.integer :user_id
      t.integer :meeting_id
      t.timestamps
    end
    add_index :meeting_participants, :user_id
    add_index :meeting_participants, :meeting_id
  end
end
