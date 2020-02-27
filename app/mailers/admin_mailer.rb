class AdminMailer < ApplicationMailer
  default to: -> { User.with_role(:admin).pluck(:email) }
  
  def new_potential_tutor(potential_tutor)
    @potential_tutor = potential_tutor
    mail(subject: t('potential_tutor.email_subject'))
  end
  
end
