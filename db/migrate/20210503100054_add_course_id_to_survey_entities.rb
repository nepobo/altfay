class AddCourseIdToSurveyEntities < ActiveRecord::Migration[5.1]
  def change
    add_column :survey_entities, :course_id, :integer, null: false, index: true
  end
end
