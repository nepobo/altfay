class ApplicationMailer < ActionMailer::Base
  default from: Rails.configuration.smtp_sender
  layout 'mailer'
end
