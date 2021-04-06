class CreateCourseTransformationSurveyInstances < ActiveRecord::Migration[5.1]
  def change
    create_table :course_transformation_survey_instances do |t|
      t.integer :survey_id, null: false, index: true
      t.integer :user_id, null: false, index: true
      t.string :email
      t.string :full_name
      t.string :birthdate
      t.string :birthtime
      t.string :city
      t.string :mother_name
      t.string :mother_birthdate
      t.string :father_name
      t.string :father_birthdate
      
      t.timestamps
    end
  end
end
