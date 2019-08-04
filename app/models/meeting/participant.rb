class Meeting::Participant < ApplicationRecord
  self.table_name = "meeting_participants"
  
  belongs_to :user
  belongs_to :meeting  
  
  validates :user, uniqueness: { scope: :meeting }
                                           
  def to_param
    id
  end
end
