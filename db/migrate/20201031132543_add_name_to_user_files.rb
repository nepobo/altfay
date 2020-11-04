class AddNameToUserFiles < ActiveRecord::Migration[5.1]
  def change
    add_column :user_files, :name, :string
  end
end
