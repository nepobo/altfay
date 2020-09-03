class User::ScheduleItem < ApplicationRecord
  self.table_name = "user_schedule_items"
  
  belongs_to :user
  validates :start_time, :end_time, presence: true
  validate :time_is_free
  
  scope :for_period, -> (start_date, end_date) { where(start_time: (start_date..end_date)) } 
  
  def start_hour
    start_time.hour
  end
  
  def include_time?(time)
    time >= self.start_time && time < self.end_time
  end
  
  def duration
    #in minutes
    (self.end_time - self.start_time) / 60
  end  
    
  private 
  
    def time_is_free
      items = User::ScheduleItem.where(user_id: user.id, start_time: (self.start_time...self.end_time))
      return if items.empty?
      errors.add(:start_time, "This time is busy.")                      
    end  
end
