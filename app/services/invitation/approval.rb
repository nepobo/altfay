class Invitation::Approval

  def initialize(user, invitation)
    @user = user
    @invitation = invitation
  end

  def perform
    return true if @invitation.approved?
    
    if @invitation.company.present?
      approve_company_invitation
    else
      approve_tutor_invitation
    end  
  end
  
  private
  
  def approve_company_invitation
    ActiveRecord::Base.transaction do
      @user.update_attributes!(company_id: @invitation.company_id)
      add_to_group
      @invitation.update_attributes!(approved_at: Time.current)
      Notification::Creator.new(user: @user,
                                originator: @invitation.tutor,
                                topic: Notification.topics[:added_to_company],
                                source: @invitation)
                           .perform    
      true
    rescue => e
      false
    end  
  end
  
  def approve_tutor_invitation
    ActiveRecord::Base.transaction do
      @invitation.tutor.add_subscriber(@user)
      add_to_group
      @invitation.update_attributes!(approved_at: Time.current)
      Notification::Creator.new(user: @user,
                                originator: @invitation.tutor,
                                topic: Notification.topics[:added_to_tutor_contacts],
                                source: @invitation)
                           .perform      
      true
    rescue => e
      false
    end      
  end
  
  def add_to_group
    return true if @invitation.group.blank?
    @invitation.group.add_members([@user.id])
  end    
end