class CreateGroupAssignments < ActiveRecord::Migration[6.0]
  def change
    create_table :group_assignments do |t|
      t.integer :user_id, null: false, index: true
      t.integer :group_id, null: false, index: true
      t.integer :creator_id
      t.integer :role, null: false, default: 0
      
      t.timestamps
    end
  end
end
