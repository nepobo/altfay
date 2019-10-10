class User::Video::TimeStamp < ApplicationRecord
  self.table_name = "user_video_time_stamps"
  
  belongs_to :video, class_name: User::Video, foreign_key: :video_id
  
  validates :title, presence: true
  validates :time_from, :time_to, presence: true, unless: -> { self.default }
  
  scope :not_default, -> { where(default: false) }
  scope :ordered, -> { order(:time_from) }
  scope :find_by_title, -> (title) { where("title ILIKE ?", "%#{title}%") }
    
  def link
    return video.link if self.default
    video.link.concat("#t=#{self.time_from},#{self.time_to}")
  end
  
  def title_with_stamps
    "#{self.title} (#{self.time_from} - #{self.time_to})"
  end  
                                               
  def to_param
    id
  end 
end
