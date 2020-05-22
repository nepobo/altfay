class AddPositionToUserPersonalPages < ActiveRecord::Migration[5.1]
  def change
    add_column :occupations, :position, :integer, default: 0 
  end
end
