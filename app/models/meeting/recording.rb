require 'bbb_api'

class Meeting::Recording < ApplicationRecord
  include ::BbbApi
  
  self.table_name = 'meeting_recordings'
  
  enum visibility: [ :private, :public ], _prefix: :visibility
  
  belongs_to :owner, 
             class_name: 'User', 
             foreign_key: :user_id
  belongs_to :session, 
             class_name: 'Meeting::Session',
             foreign_key: :session_id,
             required: false
  belongs_to :meeting,
             required: false
  
  has_many :recording_users,
           class_name: 'Meeting::RecordingUser',
           foreign_key: :recording_id,
           dependent: :destroy
  
  has_many :users, through: :recording_users
  
  has_many :course_lections,
           as: :content,
           class_name: 'Course::Lection',
           dependent: :restrict_with_error      
  
  validates :name, 
            :url, 
            :bbb_meeting_id,
            :bbb_internal_meeting_id, 
            :bbb_recording_id,
            presence: true
            
  before_destroy :delete_bbb_recording    
            
  scope :ordered, -> { order(start_time: :desc) }
  
  scope :with_name, 
   -> (query) { where( 'lower(name) LIKE ?', "%#{query.try(:downcase)}%" ) }          
            
  def self.available_for(user)
    return none unless user
    
    left_joins(:recording_users)
    .where('meeting_recordings.user_id = ? OR 
            meeting_recording_users.user_id = ? OR
            (meeting_recordings.user_id IN (?) AND 
             meeting_recordings.visibility = ?)', 
             user.id, 
             user.id, 
             user.tutors.pluck(:id),
             visibilities[:public]
           )    
    .distinct        
    .ordered    
  end
  
  def owned_by?(user)
    owner == user
  end
  
  def can_be_destroyed?
    course_lections.blank?
  end
  
  def course_titles
    course_lections.map { |l| l.section&.course&.title }
                   .compact
                   .uniq
  end 
  
  private
  
  def delete_bbb_recording
    bbb.delete_recordings(self.bbb_recording_id)
  end
  
  def update_bbb_recording(meta)
    meta[:recordID] = self.bbb_recording_id
    bbb.send_api_request("updateRecordings", meta)
  end         
end
