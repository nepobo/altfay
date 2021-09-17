class Meeting::Session < ApplicationRecord
  self.table_name = 'meeting_sessions'

  belongs_to :meeting

  has_many :attendees,
           class_name: 'Meeting::Attendee',
           dependent: :destroy

  has_many :recordings,
           class_name: 'Meeting::Recording',
           foreign_key: :session_id,
           dependent: :nullify

  validates :bbb_meeting_id, presence: true

  scope :ordered, -> { order(:created_at) }

  def self.owned_by(tutor_ids)
    joins(:meeting).where("meetings.user_id IN (?)", tutor_ids)
  end

  def self.attended_by(user)
    return none unless user

    joins(:attendees)
    .where('meeting_attendees.user_id = ?', user.id)
  end

  def add_attendee(user)
    attendees.create(user_id: user.id, meeting_id: meeting.id)
  end
end
