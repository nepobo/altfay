class CreateCoursePackageItems < ActiveRecord::Migration[6.0]
  def change
    create_table :course_package_items do |t|
      t.integer :package_id, null: false, index: true
      t.integer :course_id, null: false, index: true
      t.timestamps
    end
  end
end
