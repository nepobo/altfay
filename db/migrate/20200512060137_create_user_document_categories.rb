class CreateUserDocumentCategories < ActiveRecord::Migration[5.1]
  def change
    create_table :user_document_categories do |t|
      t.integer :user_id, null: false
      t.string :title
      t.string :ancestry
      t.timestamps
    end
    add_index :user_document_categories, :user_id
    add_index :user_document_categories, :ancestry
  end
end
