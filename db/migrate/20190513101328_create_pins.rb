class CreatePins < ActiveRecord::Migration[5.0]
  def change
    create_table :pins do |t|
      t.integer :user_id
      t.string :code, limit: 5
      t.timestamps
    end
    add_index :pins, :user_id
  end
end
