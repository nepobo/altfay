class Meeting::Recording < ApplicationRecord
  self.table_name = 'meeting_recordings'
  
  enum visibility: [ :attendees, :all ], _prefix: :visible_for
  
  belongs_to :user
  belongs_to :meeting
  
  validates :name, 
            :url, 
            :bbb_meeting_id,
            :bbb_internal_meeting_id, 
            :bbb_recording_id,
            presence: true
end
