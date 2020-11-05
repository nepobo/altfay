class Invitation < ApplicationRecord
  SMS_SENDING_LIMIT = 2
  
  belongs_to :tutor, class_name: User, foreign_key: :tutor_id
  belongs_to :user, required: false
  belongs_to :group, class_name: "User::Group", foreign_key: :group_id, required: false
  has_one :notification, as: :notificatable
  
  before_create :init_fields
  after_create :set_phone_e164
  after_create :check_if_user_is_registered
  after_create :notify_user
  
  validates :phone, presence: true
  validates :phone, phone: { possible: true, types: :mobile }
  #validates :user, uniqueness: { scope: :group }
  
  def url
    routes = Rails.application.routes.url_helpers
    routes.dashboard_invitation_url(id: self.key, host: Rails.application.config.host)
  end
  
  def send_invitation
    return true if user.present?
    return true if self.sent_times > SMS_SENDING_LIMIT
    message = I18n.t("invitation.sms_text", tutor_name: tutor.full_name, url: url)
    SmsInformationService.new(self.phone_e164, message)
                         .send_sms && 
                         update_attributes(sent_times: self.sent_times + 1)
  end
  
  def self.prune_old_records
    where("created_at <= ?", Time.zone.now - 2.weeks).destroy_all
  end  
  
  private
  
    def init_fields
      self.phone.gsub!(/\s+/, "")
      self.key = SecureRandom.hex(16)
    end
    
    def set_phone_e164
      cphone = Phonelib.parse(self.phone)
      return unless cphone.valid?
      update_attributes(phone_e164: cphone.e164)
    end
    
    def check_if_user_is_registered
      user = User.find_by_phone_e164 self.phone_e164
      update_attributes(user_id: user.id) if user
    end
    
    def notify_user
      return false unless user
      User::CreateNotification.new(user, self).perform
    end  
end  
