class Company < ApplicationRecord
  belongs_to :admin, class_name: "User", foreign_key: :user_id, required: false
  has_many :users, dependent: :nullify
  
  validates :name, presence: true
  
  def to_param
    id
  end 
end  
