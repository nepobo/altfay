class Meeting::RecordingUser < ApplicationRecord
  self.table_name = 'meeting_recording_users'
  
  belongs_to :user
  
  belongs_to :recording,
             class_name: 'Meeting::Recording',
             foreign_key: :recording_id
end