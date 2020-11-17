class CreateCompanyAssignments < ActiveRecord::Migration[5.1]
  def change
    create_table :company_assignments do |t|
      t.integer :company_id, null: false, index: true
      t.bigint :user_id, null: false, index: true
      t.bigint :company_group_id, null: false, index: true
      t.timestamps
    end
    add_column :user_groups, :company_assignment_id, :bigint
  end
end
