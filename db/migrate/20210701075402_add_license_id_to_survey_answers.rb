class AddLicenseIdToSurveyAnswers < ActiveRecord::Migration[6.0]
  def change
    add_column :survey_answers, :license_id, :integer, index: true
  end
end
