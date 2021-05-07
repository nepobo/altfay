class Meeting::Recording < ApplicationRecord
  self.table_name = 'meeting_recordings'
  
  belongs_to :user
  belongs_to :meeting
  
  with_options presence: true do
    validates :name, :url, :bbb_meeting_id, :bbb_recording_id
  end
end
