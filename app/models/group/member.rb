class Group::Member < ApplicationRecord
  PUPIL = 0
  TEACHER = 1
  ADMIN = 2

  enum role: { pupil: PUPIL,
               teacher: TEACHER,
               admin: ADMIN }

  belongs_to :user, required: false
  belongs_to :group

  after_create :generate_course_licenses
  before_destroy :delete_course_licenses

  scope :pupils, -> { where(role: roles[:pupil]) }
  scope :teachers, -> { where(role: roles[:teacher]) }
  scope :admins, -> { where(role: roles[:admin]) }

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
      CourseJobs::CreateGroupUsersLicensesJob.perform_async([user],
                                                            group.courses,
                                                            group)
    end

    def delete_course_licenses
      CourseJobs::DestroyGroupUsersLicensesJob.perform_async([user],
                                                             group.courses,
                                                             group)
    end
end
