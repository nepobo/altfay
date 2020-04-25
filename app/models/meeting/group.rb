class Meeting::Group < ApplicationRecord
  self.table_name = "meeting_groups"
  
  belongs_to :meeting 
  belongs_to :group, class_name: "User::Group", foreign_key: :user_group_id
  
  validates :group, uniqueness: { scope: :meeting }
                                           
  def to_param
    id
  end
end
