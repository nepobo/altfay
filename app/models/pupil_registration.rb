class PupilRegistration
  include ActiveModel::Model
  
  attr_accessor(
    :first_name, :last_name, :phone, :email, :password, :password_confirmation
  )
  
  attr_reader :user
    
  validates :first_name, length: { maximum: 256 }, presence: true
  validates :last_name, length: { maximum: 256 }, presence: true
  validates :phone, presence: true
  validates :phone, phone: { possible: true, types: :mobile }
  validate :phone_uniqueness
          
  validates :password, length: { minimum: 6 }, confirmation: true          
  
  def register()
    return false if invalid?
    ActiveRecord::Base.transaction do
      create_user
      @user.add_role :pupil
    end
    SmsService.new({ user: @user, action_type: "activate_account" }).perform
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
		hash[:first_name] = first_name
		hash[:last_name] = last_name
    hash[:phone] = phone
    hash[:password] = password
    hash[:password_confirmation] = password_confirmation
    cphone = Phonelib.parse(phone)
    hash[:phone_e164] = cphone.e164  
		@user ||= User.new(hash)
		@user.save!
  end
end  
