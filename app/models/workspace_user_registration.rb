class WorkspaceUserRegistration
  include ActiveModel::Model
  
  attr_accessor(
    :first_name, :last_name, :phone, :password, :password_confirmation, 
    :main_tutor_id, :accepted_terms
  )
  
  attr_reader :user
    
  validates :first_name, length: { maximum: 256 }, presence: true
  validates :last_name, length: { maximum: 256 }, presence: true
  validates :phone, presence: true
  validates :phone, phone: { possible: true, types: :mobile }
  validate :phone_uniqueness
  validates :accepted_terms, acceptance: true,
                             unless: -> { !Rails.configuration.terms } 
           
  def register()
    return false if invalid?
    ActiveRecord::Base.transaction do
      @password = rand(100..99999).to_s.rjust(6, "0")
      create_user
      @user.add_role :pupil
      WorkspaceUser.create(user_id: @user.id, tutor_id: main_tutor_id)
      SmsInformationService.new({ user: @user, text: I18n.t('sms.wellcome_text', password: @password, name: first_name) }).perform
      SmsService.new({ user: @user, action_type: "activate_account" }).perform
    end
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
    
  def create_user
    hash = {}
		hash[:first_name] = first_name.capitalize
		hash[:last_name] = last_name.capitalize
    hash[:phone] = phone
    hash[:main_tutor_id] = main_tutor_id
    hash[:password] = @password
    hash[:password_confirmation] = @password_confirmation
    hash[:accepted_terms] = accepted_terms
    cphone = Phonelib.parse(phone)
    hash[:phone_e164] = cphone.e164  
		@user ||= User.new(hash)
		@user.save!
  end
end  
