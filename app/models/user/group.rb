class User::Group < ApplicationRecord
  self.table_name = "user_groups"
  
  belongs_to :owner, class_name: "User", foreign_key: :user_id
  has_many :subscriptions, class_name: "User::Group::Subscription"

  validates :name, presence: true
  
  scope :ordered, -> { order(:created_at) }
  scope :find_by_name, -> (name) { where("name ILIKE ?", "%#{name}%") }
  
  def to_param
    self.id
  end  
end  
