class CreateUserLessons < ActiveRecord::Migration[5.1]
  def change
    create_table :lessons do |t|
      t.integer :user_id
      t.integer :lesson_type_id
      t.string :title
      t.text :description
      t.string :slug
      t.datetime :start_time
            
      t.timestamps
    end
  end
end
