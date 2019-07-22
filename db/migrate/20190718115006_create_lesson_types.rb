class CreateLessonTypes < ActiveRecord::Migration[5.1]
  def change
    create_table :lesson_types do |t|
      t.string :user_id
      t.string :title
      t.integer :duration
      t.timestamps
    end
  end
end
