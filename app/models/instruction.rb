class Instruction < ApplicationRecord
  has_and_belongs_to_many :roles, join_table: :instructions_roles

  validates :title, presence: true
  
  scope :ordered, -> { order(:title) }
end  