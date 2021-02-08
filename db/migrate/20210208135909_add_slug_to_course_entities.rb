class AddSlugToCourseEntities < ActiveRecord::Migration[5.1]
  def change
    add_column :course_entities, :slug, :string, index: true
  end
end
