class CreateCompanySubjectUsers < ActiveRecord::Migration[5.1]
  def change
    create_table :company_subject_users, id: false do |t|
      t.integer :company_subject_id, null: false
      t.integer :user_id, null: false
    end
  end
end
