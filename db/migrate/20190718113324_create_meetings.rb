class CreateMeetings < ActiveRecord::Migration[5.1]
  def change
    create_table :meetings do |t|
      t.integer :user_id
      t.string :title
      t.text :description
      t.string :slug
      t.datetime :start_time
            
      t.timestamps
    end
  end
end
