class SchoolRegistration
  include ActiveModel::Model
  include ActiveModel::Validations::Callbacks
  
  attr_accessor(
    :first_name, :last_name, :time_zone, :language, :company_id, :accepted_terms, 
    :password, :password_confirmation, :company_group_id, :company_subject_ids, 
    :company_role, :username, :name, :group_ids
  )
  
  attr_reader :user
  
  with_options presence: true do 
    validates :first_name, :last_name, length: { maximum: 256 }
    #validates :username, length: { minimum: 4 }
    validates :company_role
  end
  
  validates :password, length: { minimum: 6 }, confirmation: true
  validates :accepted_terms, acceptance: true,
                             unless: -> { !Rails.configuration.terms }

  #validate :username_is_unique                             
        
  def register
    return false if invalid?
    ActiveRecord::Base.transaction do
      create_user
      set_time_zone
      create_default_meeting
      add_user_to_company
      assign_user_role
      add_company_subjects
      create_assignments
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
    hash[:username] = generate_username #username.strip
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
      @user.add_role(:tutor) && @user.add_role(:school_tutor)
      @user.create_personal_page 
      @user.create_tutor_profile
    else 
      @user.add_role(:pupil) && @user.add_role(:school_pupil)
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
  
  def generate_username
    @company = Company.find_by_id self.company_id
    if self.company_role == 'tutor'
      total_teachers = @company.tutors.size
      ['teacher', @company.id, (total_teachers +1)].join
    else
      total_pupils = @company.pupils.size
      ['pupil', @company.id, (total_pupils +1)].join
    end    
  end
  
  def create_assignments
    return if @user.pupil?
    groups = @company.groups.where(id: self.group_ids)
    groups.each do |group|
      next if @user.company_assignments
                    .exists?(company_group_id: group.id)
      @user.company_assignments
           .create({company_id: @company.id, company_group_id: group.id})                 
    end
  end  
end  
