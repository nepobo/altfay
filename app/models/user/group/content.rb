class User::Group::Content < ApplicationRecord
  self.table_name = "user_group_contents"

  belongs_to :group, class_name: "User::Group"
  belongs_to :contentable, polymorphic: true
end  
