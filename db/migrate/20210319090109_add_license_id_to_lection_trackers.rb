class AddLicenseIdToLectionTrackers < ActiveRecord::Migration[5.1]
  def change
    add_column :course_lection_trackers, :license_id, :integer, index: true, null: false
    remove_column :course_lection_trackers, :user_id
    remove_column :course_lection_trackers, :course_id
  end
end
