class Company::Subscription < ApplicationRecord 
  self.table_name = 'company_subscriptions'
  
  belongs_to :user, class_name: 'User', 
                    foreign_key: :user_id
                    
  belongs_to :company
  
  after_create :notify_company_admin

  scope :ordered, -> { joins(:user).order('users.first_name, users.last_name') }
  
  def self.search_by_user_full_name(query)
    joins(:pupil)
    .where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?", 
           "%#{query.try(:downcase)}%") 
  end  
    
  private 
  
    def notify_company_admin
      CompanyMailer.new_subscription_email(user, company.admin).deliver_now
    end  
end
