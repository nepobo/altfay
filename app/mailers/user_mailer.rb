# frozen_string_literal: true

class UserMailer < ApplicationMailer
  def verify_email(user, url)
    @user = user
    @url = url
    mail(to: @user.email, subject: t('landing.welcome'))
  end
  
  def wellcome_email(user)
    @user = user
    mail(to: @user.email, subject: t('landing.welcome'))
  end  

  def password_reset(user, url)
    @user = user
    @url = url
    mail to: user.email, subject: t('reset_password.subtitle')
  end
  
  def wellcome_tutor_email(user)
    @user = user
    mail(to: @user.email, subject: t('landing.welcome'))
  end
  
  def unread_chat_messages_email(user, unread_messages_size)
    @user = user
    @unread_messages_size = unread_messages_size
    mail(to: @user.email, subject: t('mailer.user.unread_chat_messages.title'))
  end  
end
