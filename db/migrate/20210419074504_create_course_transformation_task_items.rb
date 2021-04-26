class CreateCourseTransformationTaskItems < ActiveRecord::Migration[5.1]
  def change
    create_table :course_transformation_task_items do |t|
      t.integer :task_id, null: false, index: true
      t.string :template_name, null: false
      t.datetime :completed_at
      t.integer :position, default: 0
      t.boolean :family_tree, default: false
      t.string :ancestor_name
      
      t.timestamps
    end
  end
end
