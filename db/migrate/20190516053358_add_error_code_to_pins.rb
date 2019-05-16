class AddErrorCodeToPins < ActiveRecord::Migration[5.0]
  def change
    add_column :pins, :error_message, :string
  end
end
