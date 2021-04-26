class AddTypeToCourseEntities < ActiveRecord::Migration[5.1]
  def change
    add_column :course_entities, :type, :string
  end
end
