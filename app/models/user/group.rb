class User::Group < ApplicationRecord
  self.table_name = "user_groups"
  
  belongs_to :owner, class_name: "User", foreign_key: :user_id
  has_many :members, class_name: "User::Group::Member"

  validates :name, presence: true
  
  scope :ordered, -> { order(:created_at) }
  scope :find_by_name, -> (name) { where("name ILIKE ?", "%#{name}%") }
  
  def applicants
    return [] unless owner.tutor?
    owner.pupils.where.not(id: members.pluck(:user_id)).ordered
  end
  
  def add_members(user_ids)
    existing_user_ids = members.pluck(:user_id)
    user_ids.each do |user_id|
      members.create(user_id: user_id) unless existing_user_ids.include?(user_id)
    end  
  end  
  
  def to_param
    self.id
  end  
end  
