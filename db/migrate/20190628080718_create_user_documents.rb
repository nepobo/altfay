class CreateUserDocuments < ActiveRecord::Migration[5.1]
  def change
    create_table :user_documents do |t|
      t.integer :user_id
      t.integer :access_level
      t.string :title
      t.string :attachment
      
      t.timestamps
    end
    add_index :user_documents, :user_id
  end
end
