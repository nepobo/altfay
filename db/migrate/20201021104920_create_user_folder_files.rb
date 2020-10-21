class CreateUserFolderFiles < ActiveRecord::Migration[5.1]
  def change
    create_table :user_folder_files do |t|
      t.bigint :file_id, null: false, index: true
      t.bigint :folder_id, null: false, index: true
      
      t.timestamps
    end
  end
end
