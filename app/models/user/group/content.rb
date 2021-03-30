class User::Group::Content < ApplicationRecord
  self.table_name = "user_group_contents"

  belongs_to :group, class_name: 'User::Group'
  belongs_to :contentable, polymorphic: true
  
  after_create :generate_course_licenses
  before_destroy :delete_course_licenses
  
  private 
  
  def generate_course_licenses
    return unless self.contentable_type == 'Course::Entity'
    group.users.each do |user|
      Course::GenerateUserLicense.new(contentable, group, user).perform
    end  
  end
  
  def delete_course_licenses
    return unless self.contentable_type == 'Course::Entity'
    group.users.each do |user|
      Course::DeleteUserLicense.new(contentable, group, user).perform
    end
  end   
end  
