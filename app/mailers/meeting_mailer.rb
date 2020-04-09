class MeetingMailer < ApplicationMailer
  
  def new_meeting_email(meeting, user)
    @meeting = meeting
    @user = user
    mail(to: user.email, subject: t('mailer.meeting.new_meeting_email.subject', name: @meeting.name))
  end
  
  def meeting_updated_email(meeting, user)
    @meeting = meeting
    @user = user
    mail(to: user.email, subject: t('mailer.meeting.meeting_updated_email.subject', name: @meeting.name))
  end
  
  def meeting_canceled_email(meeting, user)
    @meeting = meeting
    @user = user
    mail(to: user.email, subject: t('mailer.meeting.meeting_canceled_email.subject', name: @meeting.name))
  end
  
end  