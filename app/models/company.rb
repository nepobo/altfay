class Company < ApplicationRecord
  has_one :admin, class_name: "User"
  has_many :users, dependent: :nullify
  
  validates :name, presence: true
  
  def to_param
    id
  end 
end  
