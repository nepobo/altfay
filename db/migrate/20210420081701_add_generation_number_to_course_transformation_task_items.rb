class AddGenerationNumberToCourseTransformationTaskItems < ActiveRecord::Migration[5.1]
  def change
    add_column :course_transformation_task_items, :generation_number, :integer
    add_column :course_transformation_task_items, :gender_line, :string
  end
end
