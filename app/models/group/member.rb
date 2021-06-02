class Group::Member < ApplicationRecord
  MEMBER = 0
  TEACHER = 1
  ADMIN = 2
  
  enum role: { member: MEMBER, 
               teacher: TEACHER,
               admin: ADMIN }

  belongs_to :user, required: false
  belongs_to :group
  
  after_create :generate_course_licenses
  before_destroy :delete_course_licenses
   
  class << self
    def ordered
      joins(:user)
      .order('group_members.role DESC, users.last_name, users.first_name')
    end  
    
    def with_name_or_phone_number(query)
      joins(:user)
      .where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ? OR 
             users.phone_e164 LIKE ?",
             "%#{query.try(:downcase)}%",
             "%#{query.try(:downcase)}%"
             )    
    end
    
    def search_by_user_full_name(query)
      joins(:user)
      .where("lower(CONCAT_WS(' ', users.first_name, users.last_name)) LIKE ?", 
              "%#{query.try(:downcase)}%")      
    end  
  end
  
  private 
  
  def generate_course_licenses
    group.courses.each do |course|
      Course::GenerateUserLicense.new(course, group, user).perform
    end  
  end
  
  def delete_course_licenses
    group.courses.each do |course|
      Course::DeleteUserLicense.new(course, group, user).perform
    end
  end       
end  
