class Instruction < ApplicationRecord
  has_and_belongs_to_many :roles, join_table: :instructions_roles

  validates :title, presence: true
  
  scope :ordered, -> { order(:title) }
  scope :with_title, -> (title) { where("title ILIKE ?", "%#{title}%") }
  
  def self.with_roles(role_ids: [])
    joins(:roles).where(roles: { id: role_ids })
  end  
end  