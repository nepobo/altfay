class CourseJobs::DestroyPackageLicensesJob
  include SuckerPunch::Job

  def perform(course_ids, package)
    ActiveRecord::Base.connection_pool.with_connection do
      CourseManager::PackageLicensesDestroyer.new(course_ids, package).perform
    end  
  end
end