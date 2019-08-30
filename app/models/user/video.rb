class User::Video < ApplicationRecord
  self.table_name = "user_videos"
  
  attr_accessor :file
  
  belongs_to :owner, class_name: 'User', foreign_key: :user_id
  
  validates :title, presence: true
  validates :access_level, numericality: { only_integer: true }
  validates_inclusion_of :access_level, in: 0..10
  validates :description, length: { maximum: 500 }
                                             
  def self.accessible_for(user)
    return none unless user.tutor_subscriptions.any?
    sql = user.tutor_subscriptions.map do |subscription|
      "user_id = #{subscription.tutor_id} AND access_level <= #{subscription.access_level}"
    end
    sql.join(' OR ') 
    where(sql)
  end  
  
  def to_param
    id
  end                                                 
end
