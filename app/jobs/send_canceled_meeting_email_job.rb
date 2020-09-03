class SendCanceledMeetingEmailJob
  include SuckerPunch::Job

  def perform(users, meeting)
    users.each do |user|
      next unless user.email.present?
      MeetingMailer.meeting_canceled_email(meeting, user).deliver_now
    end
    unless meeting.owner == meeting.creator
      MeetingMailer.meeting_canceled_email(meeting, meeting.owner).deliver_now
    end  
  end
end