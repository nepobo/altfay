class AddSlugToOccupations < ActiveRecord::Migration[5.1]
  def change
    add_column :occupations, :slug, :string
    add_index :occupations, :slug, unique: true
  end
end
