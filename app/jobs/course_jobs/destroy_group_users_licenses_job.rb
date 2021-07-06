class CourseJobs::DestroyGroupUsersLicensesJob
  include SuckerPunch::Job

  def perform(users, courses, group)
    ActiveRecord::Base.connection_pool.with_connection do
      CourseManager::GroupUsersLicensesDestroyer.new(users, courses, group).perform
    end  
  end
end