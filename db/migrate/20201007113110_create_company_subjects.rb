class CreateCompanySubjects < ActiveRecord::Migration[5.1]
  def change
    create_table :company_subjects do |t|
      t.integer :company_id, null: false
      t.string :title 
    end
  end
end
