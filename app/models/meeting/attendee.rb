class Meeting::Attendee < ApplicationRecord
  self.table_name = 'meeting_attendees'

  belongs_to :user
  belongs_to :meeting
  belongs_to :session,
             class_name: 'Meeting::Session',
             foreign_key: :session_id

  #validates :user, uniqueness: { scope: :meeting }

  def full_name
    return "" if user.blank?
    user.full_name
  end
end
