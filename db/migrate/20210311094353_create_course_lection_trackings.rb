class CreateCourseLectionTrackings < ActiveRecord::Migration[5.1]
  def change
    create_table :course_lection_trackings do |t|
      t.integer :course_id, null: false, index: true
      t.integer :user_id, null: false, index: true
      t.integer :lection_id, null: false, index: true
      t.datetime :completed_at
      t.timestamps
    end
  end
end
