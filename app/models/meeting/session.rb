class Meeting::Session < ApplicationRecord
  self.table_name = 'meeting_sessions'
  
  belongs_to :meeting
  
  has_many :attendees, 
           class_name: 'Meeting::Attendee', 
           dependent: :destroy
  
  validates :bbb_meeting_id, presence: true
  
  scope :ordered, -> { order(:created_at) }
  
  def add_attendee(user)
    attendees.create(user_id: user.id, meeting_id: meeting.id)
  end
end
