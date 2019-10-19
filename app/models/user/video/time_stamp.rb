class User::Video::TimeStamp < ApplicationRecord
  self.table_name = "user_video_time_stamps"
  
  belongs_to :video, class_name: User::Video, foreign_key: :video_id
  
  validates :title, presence: true
    
  scope :not_default, -> { where(default: false) }
  scope :default, -> { where(default: true) }
  scope :ordered, -> { order(:time_from_min, :time_from_sec) }
  scope :find_by_title, -> (title) { where("title ILIKE ?", "%#{title}%") }
  
  def self.accessible_for(user)
    return none unless user.tutor_subscriptions.any?
    sql = user.tutor_subscriptions.map do |subscription|
      "videos.user_id = #{subscription.tutor_id} AND videos.access_level <= #{subscription.access_level}"
    end
    sql.join(' OR ') 
    joins(:video).where(sql)
  end
    
  def url
    return video.url if self.default
    video.url.concat("#t=#{time_from_in_seconds},#{time_to_in_seconds}")
  end
  
  def title_with_stamps
    "#{self.title} (#{time_from_s} - #{time_to_s})"
  end
                                               
  def to_param
    id
  end
  
  def time_from_s
    [time_from_min, time_from_sec].join(".") 
  end
  
  def time_to_s
    [time_to_min, time_to_sec].join(".") 
  end  
  
  private
      
    def time_from_in_seconds
      self.time_from_min * 60 + self.time_from_sec
    end
  
    def time_to_in_seconds
      self.time_to_min * 60 + self.time_to_sec
    end 
end
