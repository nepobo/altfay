class AddCategoryIdUserFolders < ActiveRecord::Migration[5.1]
  def change
    add_column :user_folders, :category_id, :integer
    add_column :user_folders, :category_type, :string
  end
end
