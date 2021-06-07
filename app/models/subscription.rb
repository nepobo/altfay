class Subscription < ApplicationRecord  
  belongs_to :pupil, class_name: 'User', 
                     foreign_key: :user_id, 
                     required: false
  
  belongs_to :tutor, class_name: 'User', 
                     foreign_key: :tutor_id
  
  before_destroy :remove_pupil_from_groups
  after_destroy :notify_user
  
  validates :access_level, numericality: { only_integer: true }
  validates_inclusion_of :access_level, in: 0..10
  
  scope :search_by_pupil_full_name, 
    -> (query) { joins(:pupil).where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?", "%#{query.try(:downcase)}%") }
  
  scope :search_by_tutor_full_name, 
    -> (query) { joins(:tutor).where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?", "%#{query.try(:downcase)}%") }   
  
  scope :ordered, -> { joins(:pupil).order("users.first_name, users.last_name") }
      
  private 
  
  def remove_pupil_from_groups
    group_memberships = pupil.group_memberships
                             .where(group_id: tutor.group_ids)
    group_memberships.destroy_all 
  end
  
  def notify_user
    Notification::Creator.new(user: user,
                              originator: originator,
                              topic: Notification.topics[:removed_from_company])
  end
end
