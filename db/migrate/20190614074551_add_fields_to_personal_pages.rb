class AddFieldsToPersonalPages < ActiveRecord::Migration[5.1]
  def change
    add_column :personal_pages, :user_avatar, :string
    add_column :personal_pages, :published, :boolean
    add_column :personal_pages, :short_description, :text
    add_column :personal_pages, :description, :text
  end
end
