class CreateCompanyGroups < ActiveRecord::Migration[5.1]
  def change
    create_table :company_groups do |t|
      t.integer :company_id, index: true
      t.string :name
      t.text :description
      t.timestamps
    end
  end
end
