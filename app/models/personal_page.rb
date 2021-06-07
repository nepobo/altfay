class PersonalPage < ApplicationRecord
  
  RESERVED_DOMAINS = %w(www app help admin video storage turn conference meeting)
  
  translates :description, :short_description
  
  belongs_to :owner, class_name: 'User', foreign_key: :user_id, required: false
  belongs_to :company, required: false
  
  validates :subdomain, presence: true, uniqueness: true
  validates :subdomain, format: /\A[a-z]+[a-z\d\-]*\z/
  validates :subdomain, 
   exclusion: { in: RESERVED_DOMAINS, 
                message: I18n.t("personal_page.error_messages.subdomain_exclusion") }
  
  mount_uploader :user_avatar, UserPersonalPageAvatarUploader 
  
  accepts_nested_attributes_for :translations
  
  scope :published_for_locale, -> (locale) { where("show_#{locale.to_s}_version IS TRUE") }
  scope :for_tutors, -> { where.not(user_id: nil) }
  scope :for_companies, -> { where.not(company_id: nil) }
end
