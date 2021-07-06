module CourseManager
  class GroupUsersLicensesCreator

    def initialize(users, courses, group)
      @users = users
      @courses = courses
      @group = group
    end

    def perform
      @courses.each do |course|
        @users.each do |user|
          course.generate_license_for(user: user,
                                      order_id: nil,
                                      group_id: @group.id)
        end
      end
    end
  end
end