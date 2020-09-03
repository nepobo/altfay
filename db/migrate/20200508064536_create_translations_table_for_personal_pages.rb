class CreateTranslationsTableForPersonalPages < ActiveRecord::Migration[5.1]
  def change
    reversible do |dir|
      dir.up do
        User::PersonalPage.create_translation_table!({
          :description => :text,
          :short_description => :text
        }, {
          :migrate_data => true,
          :remove_source_columns => true
        })
      end

      dir.down do
        User::PersonalPage.drop_translation_table! :migrate_data => true
      end
    end
  end
end
