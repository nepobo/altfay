class SendNewMeetingEmailJob
  include SuckerPunch::Job

  def perform(users, meeting)
    users.each do |user|
      next unless user.email.present?
      MeetingMailer.new_meeting_email(meeting, user).deliver_now
    end
  end
end