class AddPublicToUserFileFolders < ActiveRecord::Migration[5.1]
  def change
    add_column :user_folders, :public, :boolean, default: false
  end
end
