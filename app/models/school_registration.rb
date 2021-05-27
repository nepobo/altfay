class SchoolRegistration
  include ActiveModel::Model
  include ActiveModel::Validations::Callbacks
  
  attr_accessor(
    :first_name, :last_name, :time_zone, :language, :company_id, :accepted_terms, 
    :password, :password_confirmation, :company_group_id, :company_subject_ids, 
    :email, :phone, :company_role, :username, :name, :group_ids
  )
  
  attr_reader :user
  
  with_options presence: true do 
    validates :first_name, :last_name, length: { maximum: 256 }
    #validates :username, length: { minimum: 4 }
    validates :company_role
  end
  
  validates :email, length: { maximum: 256 },
                    format: { with: /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i },
                    allow_blank: true
  validates :phone, phone: { possible: true, types: :mobile },
                    if: Proc.new { |r| r.phone.present? }
  
  validate :phone_uniqueness, if: Proc.new { |r| r.phone.present? }
  validate :email_uniqueness, if: Proc.new { |r| r.email.present? }
  
  validates :password, length: { minimum: 6 }, confirmation: true
  validates :accepted_terms, acceptance: true,
                             unless: -> { !Rails.configuration.terms }

  #validate :username_is_unique                             
        
  def register
    return false if invalid?
    ActiveRecord::Base.transaction do
      create_user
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
  
  def phone_uniqueness
    cphone = Phonelib.parse(self.phone)
    return unless cphone.valid?
    users_scope = User.where(phone_e164: cphone.e164)
    errors.add(:phone, I18n.t("user.phone.has_already_been_taken")) if users_scope.any?
  end
  
  def email_uniqueness
    return if self.email.blank?
    if User.where("LOWER(email) = ?", email.downcase).any?
      errors.add :email, I18n.t("user.email.has_already_been_taken")
    end
  end
  
  def create_user
    hash = {}
    hash[:uid] = "gl-#{(0...12).map { (65 + rand(26)).chr }.join.downcase}"
		hash[:first_name] = first_name.strip
		hash[:last_name] = last_name.strip
    hash[:username] = generate_username
    hash[:email] = email
    hash[:phone] = phone
    hash[:accepted_terms] = true
    hash[:language] = language
    hash[:password] = password
    hash[:password_confirmation] = password_confirmation
    hash[:simple_user] = phone.blank? && email.blank?
    hash[:name] = name
    hash[:time_zone] = time_zone || 'UTC'
		@user ||= User.new(hash)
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
