module CourseManager
  class PackageLicensesDestroyer
    def initialize(course_ids, package)
      @course_ids = course_ids
      @package = package
    end

    def perform
      @package.users.each do |user|
        package_license = user.course_licenses.find_by_course_id @package.id
        next unless package_license

        licenses = package_license.children.where(course_id: @course_ids)
        licenses.destroy_all
      end
    end
  end
end