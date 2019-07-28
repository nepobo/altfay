class BrowserDetectMailer < ApplicationMailer

  def join_meeting_email(pupil, tutor, browser, platform)
    @pupil = pupil
    @tutor = tutor
    @browser = browser
    @platform = platform
    mail(to: 'ivfefilov@gmail.com', subject: 'New attempt to join meeting')
  end

end
