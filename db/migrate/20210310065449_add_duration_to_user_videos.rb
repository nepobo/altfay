class AddDurationToUserVideos < ActiveRecord::Migration[5.1]
  def change
    add_column :user_videos, :duration, :bigint
  end
end
