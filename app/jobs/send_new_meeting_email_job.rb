class SendNewMeetingEmailJob
  include SuckerPunch::Job

  def perform(users, meeting)
    users.each do |user|
      next unless user.email.present?
      MeetingMailer.new_meeting_email(meeting, user).deliver_now
    end
    unless meeting.owner == meeting.creator
      MeetingMailer.new_meeting_email(meeting, meeting.owner).deliver_now
    end  
  end
end