# frozen_string_literal: true

class UserMailer < ApplicationMailer
  default from: Rails.configuration.smtp_sender

  def verify_email(user, url)
    @user = user
    @url = url
    mail(to: @user.email, subject: t('landing.welcome'))
  end

  def password_reset(user, url)
    @user = user
    @url = url
    mail to: user.email, subject: t('reset_password.subtitle')
  end
end
