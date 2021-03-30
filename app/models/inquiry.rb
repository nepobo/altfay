class Inquiry < ApplicationRecord
  
  validates :name, :email, :message, presence: true
  
  scope :ordered, -> { order(:created_at) }
  
end
