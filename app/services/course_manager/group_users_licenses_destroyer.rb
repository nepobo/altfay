module CourseManager
  class GroupUsersLicensesDestroyer

    def initialize(users, courses, group)
      @users = users
      @courses = courses
      @group = group
    end

    def perform
      licenses = Course::License.where(user_id: @users.map(&:id),
                                       course_id: @courses.map(&:id),
                                       group_id: @group.id)
      licenses.discard_all
    end
  end
end