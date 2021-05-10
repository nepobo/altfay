class Meeting::Recording < ApplicationRecord
  self.table_name = 'meeting_recordings'
  
  enum visibility: [ :private, :public ], _prefix: :visibility
  
  belongs_to :owner, 
             class_name: 'User', 
             foreign_key: :user_id
  belongs_to :session, 
             class_name: 'Meeting::Session',
             foreign_key: :session_id
  belongs_to :meeting
  
  validates :name, 
            :url, 
            :bbb_meeting_id,
            :bbb_internal_meeting_id, 
            :bbb_recording_id,
            presence: true
            
  scope :ordered, -> { order(start_time: :desc) }          
            
  def self.available_for(user)
    return none unless user
    
    attended_sessions = Meeting::Session.attended_by(user)
    
    where('user_id = ? OR session_id IN (?)', user.id, attended_sessions.pluck(:id))
    .ordered    
  end
  
  def owned_by?(user)
    owner == user
  end           
end
