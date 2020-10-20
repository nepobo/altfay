class User::File < ApplicationRecord
  self.table_name = "user_files"
  
  belongs_to :owner, class_name: "User", foreign_key: :user_id
  belongs_to :folder, class_name: "User::FileFolder", 
                      foreign_key: :folder_id,
                      required: false
  belongs_to :content, polymorphic: true
  has_many :group_contents, as: :contentable, 
                            class_name: "User::Group::Content"
  has_many :groups, through: :group_contents 
  
end  