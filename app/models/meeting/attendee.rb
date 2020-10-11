class Meeting::Attendee < ApplicationRecord
  self.table_name = "meeting_attendees"
  
  belongs_to :user
  belongs_to :meeting  
  
  #validates :user, uniqueness: { scope: :meeting }
end
