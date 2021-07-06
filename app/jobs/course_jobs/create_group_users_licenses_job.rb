class CourseJobs::CreateGroupUsersLicensesJob
  include SuckerPunch::Job

  def perform(users, courses, group)
    ActiveRecord::Base.connection_pool.with_connection do
      CourseManager::GroupUsersLicensesCreator.new(users, courses, group).perform
    end  
  end
end