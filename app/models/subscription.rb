class Subscription < ApplicationRecord  
  belongs_to :pupil, class_name: "User", foreign_key: :user_id, required: false
  belongs_to :tutor, class_name: "User", foreign_key: :tutor_id
  has_many :group_subscriptions, class_name: "User::Group::Subscription", dependent: :destroy 
  
  validates :access_level, numericality: { only_integer: true }
  validates_inclusion_of :access_level, in: 0..10
  
  scope :search_by_pupil_full_name, 
    -> (query) { joins(:pupil).where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?", "%#{query.try(:downcase)}%") }
  
  scope :search_by_tutor_full_name, 
    -> (query) { joins(:tutor).where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?", "%#{query.try(:downcase)}%") }   
  
  scope :ordered, -> { joins(:pupil).order("users.first_name, users.last_name") }
    
  def set_access_level(level)
    update_attributes(access_level: level)
  end
  
  def to_param
    id
  end
end
