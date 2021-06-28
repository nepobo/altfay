class AddTypeToCourseLicenses < ActiveRecord::Migration[6.0]
  def change
    add_column :course_licenses, :type, :string
  end
end
