class Occupation < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged
  
  validates :title, presence: true
  validates :slug, :title, uniqueness: true
  
  def should_generate_new_friendly_id?
    title_changed?
  end
end
