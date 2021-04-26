class CreateCourseTransformationTasks < ActiveRecord::Migration[5.1]
  def change
    create_table :course_transformation_tasks do |t|
      t.integer :license_id, null: false, index: true
      t.integer :position, default: 0
      t.datetime :completed_at
      
      t.timestamps
    end
  end
end
