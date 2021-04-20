class AddGenderToCourseTransformationSurveys < ActiveRecord::Migration[5.1]
  def change
    add_column :course_transformation_surveys, :gender, :string
  end
end
