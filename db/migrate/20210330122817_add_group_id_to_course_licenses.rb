class AddGroupIdToCourseLicenses < ActiveRecord::Migration[5.1]
  def change
    add_column :course_licenses, :group_id, :integer
  end
end
