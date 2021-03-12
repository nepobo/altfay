class RenameCourseLectionTrackings < ActiveRecord::Migration[5.1]
  def change
    rename_table :course_lection_trackings, :course_lection_trackers
  end
end
