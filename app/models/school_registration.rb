class SchoolRegistration
  include ActiveModel::Model
  include ActiveModel::Validations::Callbacks
  
  attr_accessor(
    :first_name, :last_name, :time_zone, :language, :company_id, :accepted_terms, 
    :password, :password_confirmation, :company_group_id, :company_subject_ids, 
    :company_role, :username, :name
  )
  
  attr_reader :user
  
  with_options presence: true do 
    validates :first_name, :last_name, length: { maximum: 256 }
    validates :username, length: { minimum: 4 }
    validates :company_role
  end
  
  validates :password, length: { minimum: 6 }, confirmation: true
  validates :accepted_terms, acceptance: true,
                             unless: -> { !Rails.configuration.terms }

  validate :username_is_unique                             
        
  def register
    return false if invalid?
    ActiveRecord::Base.transaction do
      create_user
      set_time_zone
      create_default_meeting
      add_user_to_company
      assign_user_role
      add_company_subjects
      add_user_to_company_group
    end
    true
  rescue ActiveRecord::StatementInvalid => e
    errors.add(:base, e.message)
    false
  end
  
  private
  
  def username_is_unique
    if User.where("LOWER(username) = ?", username.downcase).any?
      errors.add :username, I18n.t("user.username.has_already_been_taken")
    end
  end  
  
  def create_user
    hash = {}
    hash[:uid] = "gl-#{(0...12).map { (65 + rand(26)).chr }.join.downcase}"
		hash[:first_name] = first_name.strip
		hash[:last_name] = last_name.strip
    hash[:username] = username.strip
    hash[:accepted_terms] = accepted_terms
    hash[:language] = language
    hash[:password] = password
    hash[:password_confirmation] = password_confirmation
    hash[:simple_user] = true
    hash[:name] = name
		@user ||= User.new(hash)
		@user.save!
  end
      
  def set_time_zone
    user_time_zone = ActiveSupport::TimeZone::MAPPING.key(time_zone)
    return unless user_time_zone
    @user.time_zone = user_time_zone 
    @user.save!
  end
  
  def create_default_meeting
    meeting = Meeting.create!(owner: @user,
                              default: true,
                              name: I18n.t("default_meeting", name: @user.full_name))
    @user.default_meeting = meeting
    @user.save!
  end
  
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
  
  def add_company_subjects
    return unless @user.tutor?
    subjects = @company.subjects.where(id: self.company_subject_ids)
    @user.company_subjects << subjects if subjects.any?
  end  
  
  def add_user_to_company_group
    group = @company.groups.find_by_id self.company_group_id
    return unless group
    group.add_member(@user)
  end  
  
end  
