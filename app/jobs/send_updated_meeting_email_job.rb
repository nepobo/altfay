class SendUpdatedMeetingEmailJob
  include SuckerPunch::Job

  def perform(users, meeting)
    users.each do |user|
      next unless user.email.present?
      MeetingMailer.meeting_updated_email(meeting, user).deliver_now
    end
    unless meeting.owner == meeting.creator
      MeetingMailer.meeting_updated_email(meeting, meeting.owner).deliver_now
    end  
  end
end