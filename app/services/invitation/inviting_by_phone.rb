class Invitation::InvitingByPhone

  def initialize(tutor, opts)
    @tutor = tutor
    @phone = opts[:phone]
    @group_id = opts[:group_id]
    @company_id = opts[:company_id]
    @company_group_id = opts[:company_group_id]
    @role = opts[:role]
  end

  def perform
    unless phone_valid? 
      @message = I18n.t("invitation.invalid_phone")  
      return false
    end
    
    #if user_is_already_invited?
    #  @message = I18n.t("invitation.user_is_already_invited")
    #  return false
    #end
        
    if user_is_already_subscribed?
      @message = I18n.t("invitation.user_is_already_subscribed")
      return false
    end
    
    return true if user_is_already_invited?
    
    invitation = @tutor.invitations.new(phone: @phone, 
                                        group_id: @group_id,
                                        company_id: @company_id,
                                        company_group_id: @company_group_id,
                                        user_role: @role)
                                            
    if invitation.save && invitation.send_invitation
      true
    else   
      @message = I18n.t("invitation.create_invitation_error")
      false
    end  
  end

  def error_message
    @message
  end
  
  private
  
    def phone_valid?
      @cphone = Phonelib.parse(@phone)
      @cphone.valid?
    end
    
    def user_is_already_subscribed?
      subscription = @tutor.pupil_subscriptions
                           .joins(:pupil)
                           .where("users.phone_e164 = ?", @cphone.e164).first
      subscription.present?                    
    end 
    
    def user_is_already_invited?
      invitation = @tutor.invitations.find_by_phone_e164 @cphone.e164
      #just send sms again to user
      invitation.send_invitation if invitation
      invitation.present?
    end 
end
