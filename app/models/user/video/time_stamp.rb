class User::Video::TimeStamp < ApplicationRecord
  self.table_name = "user_video_time_stamps"
  
  belongs_to :video, class_name: User::Video, foreign_key: :video_id
  
  validates :title, :time_from, :time_to, presence: true
  
  def link
    video.link.concat("#t=#{self.time_from},#{self.time_to}")
  end  
                                               
  def to_param
    id
  end
end
