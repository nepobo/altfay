class AddDiscardedAtToCourseLicenses < ActiveRecord::Migration[6.0]
  def change
    add_column :course_licenses, :discarded_at, :datetime
    add_index :course_licenses, :discarded_at
  end
end
