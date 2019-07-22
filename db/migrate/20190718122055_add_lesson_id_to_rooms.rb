class AddLessonIdToRooms < ActiveRecord::Migration[5.1]
  def change
    add_column :rooms, :lesson_id, :integer
  end
end
