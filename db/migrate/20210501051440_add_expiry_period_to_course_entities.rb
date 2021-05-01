class AddExpiryPeriodToCourseEntities < ActiveRecord::Migration[5.1]
  def change
    add_column :course_entities, :expiry_period, :integer
  end
end
