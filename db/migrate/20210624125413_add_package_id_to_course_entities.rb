class AddPackageIdToCourseEntities < ActiveRecord::Migration[6.0]
  def change
    add_column :course_entities, :package_id, :integer
  end
end
