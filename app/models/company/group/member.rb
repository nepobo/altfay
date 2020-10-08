class Company::Group::Member < ApplicationRecord
  self.table_name = "company_group_members"

  belongs_to :user, required: false
  belongs_to :group, class_name: "Company::Group"
  
  scope :ordered, -> { includes(:user).order("users.first_name, users.last_name") }
  scope :search_by_user_full_name, 
    -> (query) { joins(:user).where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?", "%#{query.try(:downcase)}%") }    

  after_create :add_member_to_tutor_groups
  before_destroy :remove_member_from_tutor_groups  

  def to_param
    id
  end
  
  private 
  
  def add_member_to_tutor_groups
    group.user_groups.each do |group|
      group.add_members([self.user_id])
      group.owner.add_subscriber(self.user)
    end  
  end
  
  def remove_member_from_tutor_groups
    group.user_groups.each do |group|
      group.delete_members([self.user_id])
      #User::DeleteContact.new(group.owner, user).perform
    end
  end    
end  