class Invitation::InvitingByEmail

  def initialize(tutor, opts)
    @tutor = tutor
    @email = opts[:email]&.strip&.downcase
    @group_id = opts[:group_id]
    @company_id = opts[:company_id]
  end

  def perform
    unless email_valid? 
      @message = I18n.t('invitation.invalid_email')  
      return false
    end
            
    #if user_is_already_subscribed?
    #  @message = I18n.t('invitation.user_is_already_subscribed')
    #  return false
    #end
    
    #return true if user_is_already_invited?
    
    invitation = @tutor.invitations.new(email: @email, 
                                        group_id: @group_id,
                                        company_id: @company_id,
                                        mode: Invitation.modes[:by_email])
                                                                            
    if invitation.save && invitation.send_invitation
      true
    else
      @message = I18n.t('invitation.create_invitation_error')
      false
    end  
  end

  def error_message
    @message
  end
  
  private
  
  def email_valid?
    @email.match?(/\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i)
  end
    
  def user_is_already_subscribed?
    @company_id.present? ? 
    check_company_subscription : 
    check_tutor_subscription                   
  end
  
  def check_company_subscription
    User.exists?(company_id: @company_id, email: @email)
  end
  
  def check_tutor_subscription
    subscription = @tutor.pupil_subscriptions
                         .joins(:pupil)
                         .where('users.email = ?', @email).first
    subscription.present? 
  end     
    
  def user_is_already_invited?
    invitation = @tutor.invitations.find_by_email @email
    invitation.send_invitation if invitation
    invitation.present?
  end 
end
