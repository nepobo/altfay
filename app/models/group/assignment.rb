class Group::Assignment < ApplicationRecord
  TEACHER = 0
  ADMIN = 1
  
  enum role: { teacher: TEACHER, 
               admin: ADMIN }
  
  belongs_to :user
  belongs_to :group
    
  scope :ordered, -> { includes(:group).order('groups.name') }
end