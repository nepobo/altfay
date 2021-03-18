class AddMultiformatToUserVideos < ActiveRecord::Migration[5.1]
  def change
    add_column :user_videos, :multiformat, :boolean, default: false
  end
end
