class Subscription < ApplicationRecord  
  belongs_to :pupil, class_name: 'User', 
                     foreign_key: :user_id, 
                     required: false
  
  belongs_to :tutor, class_name: 'User', 
                     foreign_key: :tutor_id
  
  before_destroy :remove_pupil_from_groups
  #after_create :notify_pupil
  
  scope :ordered, -> { joins(:pupil).order('users.first_name, users.last_name') }
      
  private
  
  def notify_pupil
    #Notification::Creator.new(user: pupil,
    #                          originator: tutor,
    #                          topic: Notification.topics[:added_to_tutor_contacts],
    #                          source: self)
    #                     .perform  
  end  
  
  def remove_pupil_from_groups
    group_memberships = pupil.group_memberships
                             .where(group_id: tutor.group_ids)
    group_memberships.destroy_all 
  end
end
