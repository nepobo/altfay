class AddActionToUserPins < ActiveRecord::Migration[5.1]
  def change
    add_column :user_pins, :action_type, :integer, default: 0
  end
end
