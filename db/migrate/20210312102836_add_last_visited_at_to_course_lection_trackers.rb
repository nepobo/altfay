class AddLastVisitedAtToCourseLectionTrackers < ActiveRecord::Migration[5.1]
  def change
    add_column :course_lection_trackers, :last_visited_at, :datetime
  end
end
