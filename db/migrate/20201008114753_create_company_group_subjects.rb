class CreateCompanyGroupSubjects < ActiveRecord::Migration[5.1]
  def change
    create_table :company_group_subjects do |t|
      t.integer :company_subject_id, null: false
      t.integer :group_id, null: false, index: true
      t.integer :user_id, null: false
      t.timestamps
    end
  end
end
