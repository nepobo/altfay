class AddParentIdToOccupations < ActiveRecord::Migration[5.1]
  def change
    add_column :occupations, :parent_id, :integer
  end
end
