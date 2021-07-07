module CourseManager
  class PackageLicensesDestroyer
    def initialize(course_ids, package)
      @course_ids = course_ids
      @package = package
    end

    def perform
      @package.licenses.kept.each do |package_license|
        licenses = package_license.children.where(course_id: @course_ids)
        licenses.discard_all
      end
    end
  end
end