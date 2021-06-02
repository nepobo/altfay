class Company::Subject < ApplicationRecord
  belongs_to :company
  
  has_and_belongs_to_many :users
  
  validates :title, presence: true
  
  scope :ordered, -> { order(:title) }
  
  scope :with_title, -> (title) { where("title ILIKE ?", "%#{title}%") }
end  