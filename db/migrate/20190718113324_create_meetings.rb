class CreateMeetings < ActiveRecord::Migration[5.1]
  def change
    create_table :meetings do |t|
      t.integer :user_id, index: true
      t.string :name
      t.text :description
      t.string :uid, index: true
      t.datetime :start_time
            
      t.timestamps
    end
  end
end
