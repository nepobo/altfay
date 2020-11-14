class CreateCompanySubjectsUsers < ActiveRecord::Migration[5.1]
  def change
    create_table :company_subjects_users, id: false do |t|
      t.integer "user_id", null: false
      t.integer "subject_id", null: false
    end
  end
end
