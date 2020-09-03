class ChangePersonalPagesToUserPersonalPages < ActiveRecord::Migration[5.1]
  def change
    rename_table :personal_pages, :user_personal_pages
  end
end
