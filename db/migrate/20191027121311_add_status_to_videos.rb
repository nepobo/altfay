class AddStatusToVideos < ActiveRecord::Migration[5.1]
  def change
     add_column :user_videos, :status, :integer, default: 0  
  end
end
