class Company::Subscription < ApplicationRecord 
  self.table_name = "company_subscriptions"
  
  belongs_to :pupil, class_name: "User", foreign_key: :user_id
  belongs_to :company
  
  after_create :notify_company_admin
  
  scope :search_by_pupil_full_name, 
    -> (query) { joins(:pupil).where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?", "%#{query.try(:downcase)}%") }
  
  scope :ordered, -> { joins(:pupil).order("users.first_name, users.last_name") }
    
  def to_param
    id
  end
  
  #private 
  
    def notify_company_admin
      CompanyMailer.new_subscription_email(pupil, company.admin).deliver_now
    end  
end
