class User::Group < ApplicationRecord
  self.table_name = "user_groups"
  
  belongs_to :owner, class_name: "User", foreign_key: :user_id

  validates :name, presence: true
end  
