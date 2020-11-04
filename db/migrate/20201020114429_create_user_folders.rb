class CreateUserFolders < ActiveRecord::Migration[5.1]
  def change
    create_table :user_folders do |t|
      t.bigint :user_id, null: false, index: true
      t.string :name
      t.string :ancestry, index: true
      
      t.timestamps
    end
  end
end
