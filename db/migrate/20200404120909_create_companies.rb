class CreateCompanies < ActiveRecord::Migration[5.1]
  def change
    create_table :companies do |t|
      t.integer :user_id
      t.string :name
      t.string :content_page_slug
      t.timestamps
    end
    
    add_column :users, :company_id, :integer
    add_index :users, :company_id
  end
end
