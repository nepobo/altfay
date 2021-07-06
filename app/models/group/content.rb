class Group::Content < ApplicationRecord
  belongs_to :group
  belongs_to :contentable, polymorphic: true

  after_create :generate_course_licenses
  before_destroy :delete_course_licenses

  private

    def generate_course_licenses
      return unless self.contentable_type == 'Course::Entity'
      CourseJobs::CreateGroupUsersLicensesJob.perform_async(group.users,
                                                            [contentable],
                                                            group)
    end

    def delete_course_licenses
      return unless self.contentable_type == 'Course::Entity'
      CourseJobs::DestroyGroupUsersLicensesJob.perform_async(group.users,
                                                             [contentable],
                                                             group)
    end
end
