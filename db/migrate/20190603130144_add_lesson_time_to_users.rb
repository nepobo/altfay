class AddLessonTimeToUsers < ActiveRecord::Migration[5.1]
  def change
    add_column :users, :lesson_duration, :integer, default: 60
  end
end
