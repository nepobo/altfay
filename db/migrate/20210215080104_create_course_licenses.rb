class CreateCourseLicenses < ActiveRecord::Migration[5.1]
  def change
    create_table :course_licenses do |t|
      t.integer :user_id, null: false, index: true
      t.integer :course_id, null: false, index: true
      t.integer :order_id
      t.integer :amount, default: 1
      t.datetime :expires_at
      
      t.timestamps
    end
  end
end
