class CreateUserVideos < ActiveRecord::Migration[5.1]
  def change
    create_table :user_videos do |t|
      t.integer :user_id
      t.string :title
      t.text :description
      t.integer :access_level, default: 0
      t.string :file_orig_name
      t.string :file_url
      t.integer :file_size
      t.string :file_type, limit: 32
      
      t.timestamps
    end
    add_index :user_videos, :user_id
  end
end
