class AddPublishToCoursesEntities < ActiveRecord::Migration[5.1]
  def change
    add_column :course_entities, :status, :integer, default: 0, null: false
    remove_column :course_entities, :published
  end
end
