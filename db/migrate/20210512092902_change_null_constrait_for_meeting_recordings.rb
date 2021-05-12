class ChangeNullConstraitForMeetingRecordings < ActiveRecord::Migration[5.1]
  def change
    change_column_null :meeting_recordings, :meeting_id, true
    change_column_null :meeting_recordings, :session_id, true
  end
end
