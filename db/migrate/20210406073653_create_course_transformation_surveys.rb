class CreateCourseTransformationSurveys < ActiveRecord::Migration[5.1]
  def change
    create_table :course_transformation_surveys do |t|
      t.integer :user_id, null: false, index: true
      t.string :name
      
      t.timestamps
    end
  end
end
