class CourseJobs::DestroyPackageLicensesJob
  include SuckerPunch::Job

  def perform(course_ids, package)
    CourseManager::PackageLicensesDestroyer.new(course_ids, package).perform
  end
end