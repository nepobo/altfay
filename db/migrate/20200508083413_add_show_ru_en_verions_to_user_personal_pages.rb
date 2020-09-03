class AddShowRuEnVerionsToUserPersonalPages < ActiveRecord::Migration[5.1]
  def change
    add_column :user_personal_pages, :show_ru_version, :boolean, default: false
    add_column :user_personal_pages, :show_en_version, :boolean, default: false
  end
end
