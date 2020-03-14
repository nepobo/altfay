class CreateUserGroups < ActiveRecord::Migration[5.1]
  def change
    create_table :user_groups do |t|
      t.integer :user_id, index: true
      t.string :name
      t.text :description
      t.timestamps
    end
  end
end
