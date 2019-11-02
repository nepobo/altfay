class CreateUserVideoFragments < ActiveRecord::Migration[5.1]
  def change
    create_table :user_video_time_stamps do |t|
      t.integer :video_id, index: true
      t.string :title
      t.float :time_from
      t.float :time_to
      t.timestamps
    end
  end
end
