class Group::Content < ApplicationRecord
  belongs_to :group
  belongs_to :contentable, polymorphic: true

  after_create :generate_course_licenses
  before_destroy :delete_course_licenses

  private

  def generate_course_licenses
    return unless self.contentable_type == 'Course::Entity'
    group.users.each do |user|
      CourseManager::UserLicenseCreator.new(contentable, group, user).perform
    end
  end

  def delete_course_licenses
    return unless self.contentable_type == 'Course::Entity'
    group.users.each do |user|
      CourseManager::UserLicenseCreator.new(contentable, group, user).perform
    end
  end
end
