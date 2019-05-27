class ScheduleItem < ApplicationRecord
  belongs_to :user
  validates :start_time, :end_time, presence: true
  validates_uniqueness_of :start_time, scope: :user_id
  
  scope :for_period, -> (start_date, end_date) { where(start_time: (start_date..end_date)) } 
  
  def start_hour
    start_time.hour
  end  
end
