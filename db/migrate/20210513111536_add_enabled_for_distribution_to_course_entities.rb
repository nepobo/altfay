class AddEnabledForDistributionToCourseEntities < ActiveRecord::Migration[5.1]
  def change
    add_column :course_entities, :enabled_for_distribution, :boolean, default: true
  end
end
