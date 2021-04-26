class AddStartedAtToCourseLicenses < ActiveRecord::Migration[5.1]
  def change
    add_column :course_licenses, :started_at, :datetime
  end
end
