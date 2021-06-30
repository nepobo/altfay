module CourseManager
  class UserLicenseDestroyer

    def initialize(course, group, user)
      @course = course
      @group = group
      @user = user
    end

    def perform
      license = @user.course_licenses
                     .where(group_id: @group.id, course_id: @course.id)
                     .first
      license.destroy if license
    end

  end
end