class Company::Group < ApplicationRecord
  self.table_name = "company_groups"
  
  belongs_to :company
  has_many :members, class_name: 'Company::Group::Member'
  has_many :users, through: :members
  
  validates :name, presence: true
  
  scope :ordered, -> { order(:name) }
  scope :find_by_name, -> (name) { where("name ILIKE ?", "%#{name}%") }
  
  def add_member(user)
    return unless user
    members.create(user_id: user.id)
  end  
      
  def to_param
    self.id
  end
end  
