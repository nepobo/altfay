class User::Video::Fragment < ApplicationRecord
  self.table_name = "user_video_fragments"
  
  belongs_to :video, class_name: User::Video, foreign_key: :video_id
  
  validates :title, :time_from, :time_to, presence: true
                                               
  def to_param
    id
  end
end
