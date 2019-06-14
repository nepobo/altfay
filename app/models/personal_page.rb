# frozen_string_literal: true

class PersonalPage < ApplicationRecord
  RESERVED_DOMAINS = %w(www app help admin)
  
  belongs_to :owner, class_name: 'User', foreign_key: :user_id
  
  validates :subdomain, presence: true, uniqueness: true
  validates :subdomain, format: /\A[a-z]+[a-z\d\-]*\z/
  validates :subdomain, exclusion: { in: RESERVED_DOMAINS, message: 'That subdomain is not available. Please choose another.' }
  
  mount_uploader :user_avatar, PersonalPageAvatarUploader 
end
