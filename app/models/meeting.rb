class Meeting < ApplicationRecord
  include ::UidConcern
  
  before_create :setup
  after_create :add_room

  validates :name, :start_time, presence: true

  belongs_to :owner, class_name: 'User', foreign_key: :user_id
  has_one :room, dependent: :destroy
  
  accepts_nested_attributes_for :room
  
  scope :upcoming, -> { where("start_time >= ?", Time.current) }
  scope :previous, -> { where("start_time < ?", Time.current) }
  
  def owned_by?(user)
    return false if user.nil?
    owner == user 
  end
  
  def running?
    room.running?
  end  
    
  private
    
  def setup
    self.uid = random_uid
  end
  
  def add_room
    create_room(owner: owner, name: name)
  end  
end  
