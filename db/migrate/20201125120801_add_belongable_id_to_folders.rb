class AddBelongableIdToFolders < ActiveRecord::Migration[5.1]
  def change
    add_column :user_folders, :belongable_id, :bigint
    add_column :user_folders, :belongable_type, :string
    add_column :user_folders, :homeworks_folder, :boolean, default: false
    remove_column :user_folders, :category_id
    remove_column :user_folders, :category_type
  end
end