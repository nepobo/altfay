class Meeting::Participant < ApplicationRecord
  self.table_name = "meeting_participants"
  
  belongs_to :user
  belongs_to :meeting  
  
  after_create :send_new_meeting_notification
  #after_destroy :send_restricted_meeting_notification
  
  validates :user, uniqueness: { scope: :meeting }
                                           
  def to_param
    id
  end
  
  private 
  
  def dont_send_notifications
    meeting.default? || !meeting.send_email
  end  
  
  def send_new_meeting_notification
    return if dont_send_notifications
    SendNewMeetingEmailJob.perform_async([user], meeting)
  end
  
  def send_restricted_meeting_notification
    return if dont_send_notifications
    SendRestrictedMeetingEmailJob.perform_async([user], meeting)
  end  
end
