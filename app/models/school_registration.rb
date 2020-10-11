class SchoolRegistration < Registration
  
  attr_accessor :company_group_id, :company_subject_ids, :company_role
  
  validates :company_role, presence: true      
        
  def register
    return false if invalid?
    ActiveRecord::Base.transaction do
      create_user
      set_time_zone
      create_default_meeting
      add_user_to_company
      assign_user_role
      add_user_to_company_group
    end
    SmsService.new({ user: @user, action_type: "activate_account" }).perform
    true
  rescue ActiveRecord::StatementInvalid => e
    errors.add(:base, e.message)
    false
  end
  
  private
  
  def add_user_to_company
    @company = Company.find_by_id self.company_id
    raise "Unable to find company" unless @company
    @user.company = @company
    @user.save!
  end  
  
  def assign_user_role
    if self.company_role == 'tutor'
      @user.add_role(:tutor) && @user.add_role(:tutor, @company)
      @user.create_personal_page 
      @user.create_tutor_profile
    else 
      @user.add_role(:pupil) && @user.add_role(:pupil, @company)
    end    
  end
  
  def add_user_to_company_group
    group = @company.groups.find_by_id self.company_group_id
    return unless group
    group.add_member(@user)
  end  
  
end  
