class AddPositionToUserFileFolders < ActiveRecord::Migration[5.1]
  def change
    add_column :user_folders, :position, :integer, default: 0
  end
end
