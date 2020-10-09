class User::Homework < ApplicationRecord
  self.table_name = "user_homeworks"
  
  belongs_to :user
  has_many :homework_groups
  has_many :groups, through: :homework_groups
  
  validates :title, presence: true
  
  scope :with_title, -> (title) { where("title ILIKE ?", "%#{title}%") }
  scope :ordered, -> { order(created_at: :desc) }
end  