class Invitation::Approval

  def initialize(user, invitation)
    @user = user
    @invitation = invitation
  end

  def perform
    if @invitation.company.present?
      approve_company_invitation
    else
      approve_tutor_invitation
    end  
  end
  
  private
  
  def approve_company_invitation
    @user.update_attributes(company_id: @invitation.company_id) &&
    add_to_company_group &&
    assign_tutor_role &&
    @invitation.update_attributes(approved_at: Time.current)
  end
  
  def approve_tutor_invitation
    @invitation.tutor.add_subscriber(@user) &&
    add_to_tutor_group &&
    @invitation.update_attributes(approved_at: Time.current)
  end
  
  def add_to_company_group
    return true if @invitation.company_group.blank?
    @invitation.company_group.add_members([@user.id])
  end
  
  def assign_tutor_role
    return true if @invitation.user_role.blank?
    return true if @invitation.user_role != 'tutor'
    return true if @user.tutor?
    @user.assign_tutor_role
  end
  
  def add_to_tutor_group
    return true if @invitation.group.blank?
    @invitation.group.add_members([@user.id])
  end    
end