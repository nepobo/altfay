class AddDescriptionToUserFiles < ActiveRecord::Migration[5.1]
  def change
    add_column :user_files, :description, :text
  end
end
