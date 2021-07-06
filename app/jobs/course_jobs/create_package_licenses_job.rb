class CourseJobs::CreatePackageLicensesJob
  include SuckerPunch::Job

  def perform(course_ids, package)
    ActiveRecord::Base.connection_pool.with_connection do
      CourseManager::PackageLicensesCreator.new(course_ids, package).perform
    end  
  end
end