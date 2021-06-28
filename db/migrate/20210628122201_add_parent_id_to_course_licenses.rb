class AddParentIdToCourseLicenses < ActiveRecord::Migration[6.0]
  def change
    add_column :course_licenses, :package_license_id, :integer
  end
end
