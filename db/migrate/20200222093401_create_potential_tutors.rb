class CreatePotentialTutors < ActiveRecord::Migration[5.1]
  def change
    create_table :potential_tutors do |t|
      t.integer :user_id
      t.text :message
      t.timestamps
    end
    add_index :potential_tutors, :user_id
  end
end
