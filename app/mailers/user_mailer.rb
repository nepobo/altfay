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

  def add_user_to_group_email(user, group, current_user)
    @user = user
    @group = group
    @current_user= current_user
    mail(to: @user.email, subject: t('mailer.user.add_user_to_group_email.title') + " " + @group.name)
  end

  def remove_user_from_group_email(user, group, current_user)
      @user = user
      @group = group
      @current_user= current_user
      mail(to: @user.email, subject: t('mailer.user.remove_user_from_group_email.title') + " " + @group.name)
  end
end
