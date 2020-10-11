class Company::Subject < ApplicationRecord
  self.table_name = "company_subjects"
  
  belongs_to :company
  
  validates :title, presence: true
  
  scope :ordered, -> { order(:title) }
  scope :with_title, -> (title) { where("title ILIKE ?", "%#{title}%") }

end  