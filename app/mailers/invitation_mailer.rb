class InvitationMailer < ApplicationMailer
  
  def tutor_invitation_email(invitation)
    @invitation = invitation
    mail(to: @invitation.email, 
         subject: t('mailer.invitation.new_tutor_invitation.subject'))
  end
  
  def company_invitation_email(invitation)
    @invitation = invitation
    mail(to: @invitation.email, 
         subject: t('mailer.invitation.new_company_invitation.subject'))
  end
  
end  