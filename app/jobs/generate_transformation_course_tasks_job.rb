class GenerateTransformationCourseTasksJob
  include SuckerPunch::Job

  def perform(license)
    TransformationCourse::GenerateTasks.new(license).perform
  end
end