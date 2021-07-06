class AddPostionToCoursePackageItems < ActiveRecord::Migration[6.0]
  def change
    add_column :course_package_items, :position, :integer, default: 0 
  end
end
