class SendRestrictedMeetingEmailJob
  include SuckerPunch::Job

  def perform(users, meeting)
    users.each do |user|
      next unless user.email.present?
      MeetingMailer.meeting_restricted_email(meeting, user).deliver_now
    end
  end
end