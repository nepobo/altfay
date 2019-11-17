class AddCategoryIdToUserVideos < ActiveRecord::Migration[5.1]
  def change
    add_column :user_videos, :video_category_id, :integer, index: true
  end
end
