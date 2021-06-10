class Invitation < ApplicationRecord
  SMS_SENDING_LIMIT = 2
  DEFAULT_LIFETIME = 2.days
  
  enum mode: { by_phone: 0, 
               by_link: 1,
               by_email: 2 }, _prefix: :invite

  belongs_to :tutor, class_name: 'User', 
                     foreign_key: :tutor_id
                     
  belongs_to :user, required: false
  
  belongs_to :group, required: false
  
  belongs_to :company, required: false
                     
  #has_one :notification, as: :notificatable, 
  #                       dependent: :destroy
  
  has_many :invitation_users, dependent: :destroy
  
  has_many :users, through: :invitation_users
  
  before_create :init_fields
  after_create :set_phone_e164, if: :invite_by_phone?
  after_create :approve_if_user_is_registered
  
  validates :phone, presence: true, if: :invite_by_phone?
  validates :phone, phone: { possible: true, types: :mobile },
                    if: :invite_by_phone?

  validates :email, length: { maximum: 256 },
                    format: { with: /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i },
                    if: :invite_by_email?
                      
  validates :expires_at, presence: true, if: :invite_by_link?                   
  
  scope :ordered, -> { order(created_at: :desc) }
  
  def self.active
    where('expires_at > ?', Time.current)
  end                                    
  
  def url
    routes = Rails.application.routes.url_helpers
    routes.invitation_url(id: self.key, host: Rails.application.config.host)
  end
  
  def send_invitation
    return true if approved? || expired?
    invite_by_phone? ? send_sms_invitation : send_email_invitation
  end
  
  def approved?
    self.approved_at.present? && user.present?
  end
  
  def expired?
    return false if self.expires_at.blank?
    self.expires_at < Time.current
  end    
  
  def self.prune_old_records
    where("created_at <= ?", Time.zone.now - 2.weeks).destroy_all
  end  
  
  private
  
  def send_sms_invitation
    return true if self.sent_times > SMS_SENDING_LIMIT
    message = I18n.t("invitation.sms_text", tutor_name: tutor.full_name, url: url)
    SmsInformationService.new(self.phone_e164, message)
                         .send_sms && 
                         update_attributes(sent_times: self.sent_times + 1)
  end
  
  def send_email_invitation
    InvitationMailer.company_invitation_email(self)
                    .deliver_now if company.present?
    InvitationMailer.tutor_invitation_email(self).deliver_now
  rescue => e
    logger.error e.inspect
    false                 
  end
  
  def init_fields
    self.phone.gsub!(/\s+/, "") if self.phone
    self.key = SecureRandom.hex(16)
    self.email.strip! if self.email
    self.email.downcase! if self.email
    self.expires_at = Time.current + DEFAULT_LIFETIME if self.expires_at.blank?
  end
  
  def set_phone_e164
    cphone = Phonelib.parse(self.phone)
    return unless cphone.valid?
    update_attributes(phone_e164: cphone.e164)
  end
  
  def approve_if_user_is_registered
    return if invite_by_link?
    
    #automatically approve if user is registered already
    user = if invite_by_phone? 
      User.find_by_phone_e164 self.phone_e164
    else
      User.find_by_email self.email
    end  
    return unless user
    
    Invitation::Approval.new(user, self).perform
  end
end  
