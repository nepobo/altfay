class AddAncestryToUserVideoCategories < ActiveRecord::Migration[5.1]
  def change
    add_column :user_video_categories, :ancestry, :string
    add_index :user_video_categories, :ancestry
  end
end
