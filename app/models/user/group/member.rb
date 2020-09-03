class User::Group::Member < ApplicationRecord
  self.table_name = "user_group_members"

  belongs_to :user, required: false
  belongs_to :group, class_name: "User::Group"
  
  scope :ordered, -> { includes(:user).order("users.first_name, users.last_name") }
  scope :search_by_user_full_name, 
    -> (query) { joins(:user).where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?", "%#{query.try(:downcase)}%") }    

  def to_param
    id
  end    
end  
