module CourseManager
  class UserLicenseCreator

    def initialize(course, group, user)
      @course = course
      @group = group
      @user = user
    end

    def perform
      return true if @user.licensed_courses.include?(@course)
      @user.course_licenses.create(course_id: @course.id,
                                   group_id: @group.id)
    end

  end
end