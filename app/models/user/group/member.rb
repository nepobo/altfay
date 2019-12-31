class User::Group::Member < ApplicationRecord
  self.table_name = "user_group_members"

  belongs_to :user
  belongs_to :group, class_name: "User::Group"
end  
