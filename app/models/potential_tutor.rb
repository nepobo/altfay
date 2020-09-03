class PotentialTutor < ApplicationRecord
  belongs_to :user
  
  after_create :notify_admins
  
  validates :message, presence: true, length: { maximum: 500 }
  
  def to_param
    self.id
  end  

  private 
  
    def notify_admins
      AdminMailer.new_potential_tutor(self).deliver_now
    end   
end
