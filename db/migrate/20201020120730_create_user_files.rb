class CreateUserFiles < ActiveRecord::Migration[5.1]
  def change
    create_table :user_files do |t|
      t.bigint :user_id, null: false, index: true 
      t.bigint :folder_id, index: true
      t.bigint :content_id, null: false
      t.string :content_type, null: false
      
      t.timestamps
    end
    add_index :user_files, [:content_id, :content_type]
  end
end