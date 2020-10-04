class RenameUserPersonalPageTranslations < ActiveRecord::Migration[5.1]
  def change
    rename_table :user_personal_page_translations, :personal_page_translations
    rename_column :personal_page_translations, :user_personal_page_id, :personal_page_id
  end
end
