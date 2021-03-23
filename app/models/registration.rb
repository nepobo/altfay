class Registration
  include ActiveModel::Model
  include ActiveModel::Validations::Callbacks
  
  attr_accessor(
    :first_name, :last_name, :email, :phone, :time_zone, :tutor_id, :language,
    :company_id, :accepted_terms, :password, :password_confirmation
  )
  
  attr_reader :user
      
  validates :first_name, :last_name, length: { maximum: 256 }, presence: true
  validates :phone, :email, presence: true
  validates :email, length: { maximum: 256 },
                    format: { with: /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i },
                    allow_blank: true
  validates :phone, phone: { possible: true, types: :mobile }
  validate :phone_uniqueness
  validate :email_uniqueness
  validates :password, length: { minimum: 6 }, confirmation: true
  validates :accepted_terms, acceptance: true,
                             unless: -> { !Rails.configuration.terms }           
  
  def register()
    return false if invalid?
    ActiveRecord::Base.transaction do
      create_user
      set_user_time_zone
      create_default_meeting
      #activate pupil role by default for new users
      @user.add_role :pupil
      subscribe_user
      subscribe_user_to_company
      check_invitations
    end
    send_registration_email
    SmsService.new({ user: @user, 
                     action_type: "activate_account" })
              .perform unless @user.skip_phone_verification?
    true
  rescue ActiveRecord::StatementInvalid => e
    errors.add(:base, e.message)
    false
  end
  
  private
      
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
    hash[:email] = email
    hash[:phone] = phone
    hash[:accepted_terms] = accepted_terms
    hash[:language] = language
    hash[:password] = password
    hash[:password_confirmation] = password_confirmation
    cphone = Phonelib.parse(phone)
    hash[:phone_e164] = cphone.e164  
		@user ||= User.new(hash)
		@user.save!
  end
      
  def set_user_time_zone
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
  
  def subscribe_user
    tutor = User.find_by_id tutor_id
    return unless tutor
    return unless tutor.tutor?
    tutor.add_subscriber(@user)
  end
  
  def subscribe_user_to_company
    company = Company.find_by_id company_id
    return unless company
    company.add_subscriber(@user)
  end
  
  def check_invitations
    invitations = Invitation.where(phone_e164: @user.phone_e164)
    invitations.each do |invitation|
      @user.approve_invitation(invitation)
    end  
  end
  
  def send_registration_email
    UserMailer.wellcome_email(@user).deliver_now
  rescue => e
    Rails.logger.error "Error in email delivery: #{e}"
  end
end  
