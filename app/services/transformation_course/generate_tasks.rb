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
        create_practice2_common_program
        create_30_min_practice_2_program
        create_practice_3_program
      elsif survey.time_per_day == 60
        create_60_min_practice_1_program
        create_practice2_common_program
        create_60_min_practice_2_program
        create_practice_3_program
      else
        create_90_min_practice_1_program
        create_practice2_common_program
        create_90_min_practice_2_program
        create_practice_3_program
      end
    end  
  end
  
  private
  
  def create_30_min_practice_1_program
    9.times do
      task = @license.course_transformation_tasks.create!
      item = task.items.create!(template_name: Course::Transformation::Task::LETTING_GO_OF_SOULS)
    end
    40.times do
      task = @license.course_transformation_tasks.create!
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_FATHER)
    end
    40.times do
      task = @license.course_transformation_tasks.create!
      item = task.items.create!(template_name: Course::Transformation::Task::GENERIC_DECREE_MOTHER)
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
  
  def create_practice2_common_program
    task = @license.course_transformation_tasks.create!
    item = task.items.create!(template_name: Course::Transformation::Task::FAMILY_TREE_INTRO)
    item = task.items.create!(template_name: Course::Transformation::Task::FAMILY_TREE_PSALM90)
    item = task.items.create!(template_name: Course::Transformation::Task::FAMILY_TREE_PSALM39)
    item = task.items.create!(template_name: Course::Transformation::Task::FAMILY_TREE_SYMBOL_OF_FAITH)
    item = task.items.create!(template_name: Course::Transformation::Task::FAMILY_TREE_APPEAL)
    item = task.items.create!(template_name: Course::Transformation::Task::FAMILY_TREE_APPEAL2)
  end
  
  def create_30_min_practice_2_program
    i = 0
    while i < 126 do
      ancestors = family_tree.slice(i, 2)
      task = @license.course_transformation_tasks.create!
      ancestors.each_with_index do |ancestor, index|
        create_family_tree_task_item(task, ancestor, i + index)
      end
      i += 2  
    end  
  end
  
  def create_60_min_practice_2_program
    i = 0
    while i < 126 do
      ancestors = family_tree.slice(i, 3)
      task = @license.course_transformation_tasks.create!
      ancestors.each_with_index do |ancestor, index|
        create_family_tree_task_item(task, ancestor, i + index)
      end
      i += 3  
    end
  end
  
  def create_90_min_practice_2_program
    i = 0
    while i < 124 do
      ancestors = family_tree.slice(i, 4)
      task = @license.course_transformation_tasks.create!
      ancestors.each_with_index do |ancestor, index|
        create_family_tree_task_item(task, ancestor, i + index)
      end
      i += 4  
    end
    
    #last two ancestors
    i = 124
    ancestors = family_tree.slice(i, 2)
    task = @license.course_transformation_tasks.create!
    ancestors.each_with_index do |ancestor, index|
      create_family_tree_task_item(task, ancestor, i + index)
    end
  end
  
  def family_tree
    list = ['father', 'mother', 'grandfather', 'grandmother', 'grandfather', 'grandmother']
    60.times do
      list << 'great_grandfather' << 'great_grandmother'
    end
    list  
  end
  
  def create_family_tree_task_item(task, ancestor_name, ancestor_index)
    generation_number = calculate_generation_number(ancestor_index)
    gender_line = calculate_gender_line(ancestor_index)
    task.items.create!(template_name: Course::Transformation::Task::FAMILY_TREE_PSALM90,
                       family_tree: true,
                       ancestor_name: ancestor_name,
                       generation_number: generation_number,
                       gender_line: gender_line)
    task.items.create!(template_name: Course::Transformation::Task::FAMILY_TREE_PSALM39,
                       family_tree: true,
                       ancestor_name: ancestor_name,
                       generation_number: generation_number,
                       gender_line: gender_line)
    task.items.create!(template_name: Course::Transformation::Task::FAMILY_TREE_SYMBOL_OF_FAITH,
                       family_tree: true,
                       ancestor_name: ancestor_name,
                       generation_number: generation_number,
                       gender_line: gender_line)
  end
  
  def calculate_generation_number(ancestor_index)
    generation_number = if [0,1].include? ancestor_index
      2
    elsif (2..5).include? ancestor_index
      3
    elsif (6..13).include? ancestor_index
      4
    elsif (14..29).include? ancestor_index
      5
    elsif (30..61).include? ancestor_index
      6
    else
      7
    end   
  end
  
  def calculate_gender_line(ancestor_index)
    return 'мужской' if [2,3].include?(ancestor_index) || 
                        father_line_indexes.include?(ancestor_index)
    'женской'   
  end
  
  def father_line_indexes
    indexes = []
    i = 6
    while i < 126 do
      indexes << i 
      indexes << i + 1
      i += 4
    end
    indexes
  end
  
  def create_practice_3_program
    survey = @license.course_transformation_survey
    40.times do |n|
      task = @license.course_transformation_tasks.create!
      
      if n.zero?
        item = task.items.create!(template_name: Course::Transformation::Task::PRACTICE_3_INTRO)
      end
      
      item = task.items.create!(template_name: Course::Transformation::Task::CANDLE_AFFIRMATION)
      if survey.gender == 'male'
        item = task.items.create!(template_name: Course::Transformation::Task::PRAYER_WITH_ICON_FOR_MAN)
      else
        item = task.items.create!(template_name: Course::Transformation::Task::PRAYER_WITH_ICON_FOR_WOMAN)
      end
      item = task.items.create!(template_name: Course::Transformation::Task::PRAYER_PURIFICATION_OF_RACE)
    end
  end           
end  