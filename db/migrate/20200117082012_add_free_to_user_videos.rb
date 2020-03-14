class AddFreeToUserVideos < ActiveRecord::Migration[5.1]
  def change
    add_column :user_videos, :is_free, :boolean, default: false
    add_column :user_documents, :is_free, :boolean, default: false
  end
end
