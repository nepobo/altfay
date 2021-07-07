module CourseManager
  class PackageLicensesCreator
    def initialize(course_ids, package)
      @course_ids = course_ids
      @package = package
    end

    def perform
      @package.licenses.kept.each do |package_license|
        @course_ids.each do |course_id|
            Course::GeneralCourseLicense
             .create(user_id: package_license.user_id,
                     course_id: course_id,
                     order_id: package_license.order_id,
                     package_license_id: package_license.id)
        end
      end
    end
  end
end