class CompanyMailer < ApplicationMailer
  
  def new_subscription_email(user, company_admin)
    return unless company_admin && company_admin.email.present?
    @company = company_admin.curated_company
    @user = user
    mail(to: company_admin.email, 
         subject: t('mailer.company.new_subsciprion_email.subject', company_name: @company.name))
  end
  
end  