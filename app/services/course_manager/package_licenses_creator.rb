module CourseManager
  class PackageLicensesCreator
    def initialize(course_ids, package)
      @course_ids = course_ids
      @package = package
    end

    def perform
      @package.users.each do |user|
        package_license = user.course_licenses.find_by_course_id @package.id
        next unless package_license

        @course_ids.each do |course_id|
          user.course_licenses
              .create(course_id: course_id,
                      type: 'Course::GeneralCourseLicense',
                      order_id: package_license.order_id,
                      package_license_id: package_license.id)
        end
      end
    end
  end
end