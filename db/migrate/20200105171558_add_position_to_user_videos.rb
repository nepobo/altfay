class AddPositionToUserVideos < ActiveRecord::Migration[5.1]
  def change
    add_column :user_videos, :position, :integer, default: 0
  end
end
