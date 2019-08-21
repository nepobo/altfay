class Invitation < ApplicationRecord  
  belongs_to :tutor, class_name: User, foreign_key: :tutor_id
  belongs_to :user, required: false
  
  before_create :init_fields
  after_create :set_phone_e164
  after_create :send_invitation
  
  validates :phone, presence: true
  validates :phone, phone: { possible: true, types: :mobile }
  
  def url
    routes = Rails.application.routes.url_helpers
    routes.dashboard_invitation_url(id: self.key, host: Rails.application.config.host)
  end
  
  def send_invitation
    message = I18n.t("invitation.sms_text", tutor_name: tutor.full_name, url: url)
    SmsInformationService.new(self.phone_e164, message).send_sms  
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
end  
