class RenameTableUserPersonalPagesToPersonalPages < ActiveRecord::Migration[5.1]
  def change
    rename_table :user_personal_pages, :personal_pages
  end
end
