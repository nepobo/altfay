class TransformationCourse::GenerateTasks
  
  def initialize(license)
    @license = license
  end
  
  def perform
    return true if @license.course_transformation_tasks.any?
    
    survey = @license.course_transformation_survey
    return false if survey.blank?
    
    ActiveRecord::Base.transaction do 
      if survey.time_per_day == 30
        create_30_min_practice_1_program
      elsif survey.time_per_day == 60
        create_60_min_practice_1_program
      else
        create_90_min_practice_1_program
      end
    end  
  end
  
  private
  
  def create_30_min_practice_1_program
    9.times do
      task = @license.course_transformation_tasks.create!
      template_name = Course::Transformation::Task::LETTING_GO_OF_SOULS
      item = task.items.create!(template_name: template_name)
    end
  end
  
  def create_60_min_practice_1_program
    9.times do
      task = @license.course_transformation_tasks.create!
      item = task.items.create!(template_name: Course::Transformation::Task::LETTING_GO_OF_SOULS)
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_FATHER)
    end
    31.times do
      task = @license.course_transformation_tasks.create!
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_FATHER)
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_MOTHER)
    end
    9.times do
      task = @license.course_transformation_tasks.create!
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_MOTHER)
    end
  end
  
  def create_90_min_practice_1_program
    9.times do
      task = @license.course_transformation_tasks.create!
      item = task.items.create!(template_name: Course::Transformation::Task::LETTING_GO_OF_SOULS)
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_FATHER)
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_MOTHER)
    end
    31.times do
      task = @license.course_transformation_tasks.create!
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_FATHER)
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_MOTHER)
    end
  end  
end  