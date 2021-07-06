class CourseJobs::CreatePackageLicensesJob
  include SuckerPunch::Job

  def perform(course_ids, package)
    CourseManager::PackageLicensesCreator.new(course_ids, package).perform
  end
end