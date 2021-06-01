class Meeting::Group < ApplicationRecord
  self.table_name = 'meeting_groups'
  
  belongs_to :meeting
   
  belongs_to :group, foreign_key: :user_group_id
  
  validates :group, uniqueness: { scope: :meeting }
end
