class User::Pin < ApplicationRecord
  self.table_name = "user_pins"
  
  belongs_to :user
  
  validates :code, presence: true
end
