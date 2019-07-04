class Occupation < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged
  
  has_and_belongs_to_many :users
  
  validates :title, presence: true
  validates :slug, :title, uniqueness: true
  
  scope :ordered, -> { order(:title) }
  
  def should_generate_new_friendly_id?
    title_changed?
  end
end
