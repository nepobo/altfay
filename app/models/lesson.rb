class Lesson < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged
  
  after_create :initialize_room

  validates :title, presence: true

  belongs_to :tutor, class_name: 'User', foreign_key: :user_id
  belongs_to :lesson_type, required: false
  has_one :room, dependent: :destroy
  
  def to_param
    id
  end
  
  private
  
  def initialize_room
    Room.create!(owner: tutor, name: title)
  end  
end  
