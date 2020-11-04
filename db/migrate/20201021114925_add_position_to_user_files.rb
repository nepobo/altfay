class AddPositionToUserFiles < ActiveRecord::Migration[5.1]
  def change
    add_column :user_files, :position, :integer, default: 0
  end
end
