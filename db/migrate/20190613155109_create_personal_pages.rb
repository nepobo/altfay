class CreatePersonalPages < ActiveRecord::Migration[5.1]
  def change
    create_table :personal_pages do |t|
      t.integer :user_id
      t.string :subdomain
    end
    add_index :personal_pages, :user_id
  end
end
