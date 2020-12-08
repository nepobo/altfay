class CreateInstructions < ActiveRecord::Migration[5.1]
  def change
    create_table :instructions do |t|
      t.string :title, null: false
      t.text :body
      t.string :video_uid
      
      t.timestamps
    end
    
    create_table :instructions_roles, id: false do |t|
      t.integer :instruction_id, null: false
      t.integer :role_id, null: false
    end
  end
end
