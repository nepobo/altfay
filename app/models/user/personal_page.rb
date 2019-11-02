# frozen_string_literal: true

class User::PersonalPage < ApplicationRecord
  self.table_name = "user_personal_pages"
  
  RESERVED_DOMAINS = %w(www app help admin media online)
  
  belongs_to :owner, class_name: 'User', foreign_key: :user_id
  
  validates :subdomain, presence: true, uniqueness: true
  validates :subdomain, format: /\A[a-z]+[a-z\d\-]*\z/
  validates :subdomain, exclusion: { in: RESERVED_DOMAINS, message: I18n.t("personal_page.error_messages.subdomain_exclusion") }
  
  mount_uploader :user_avatar, UserPersonalPageAvatarUploader 
end
