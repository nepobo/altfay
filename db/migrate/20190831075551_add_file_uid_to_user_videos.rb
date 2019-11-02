class AddFileUidToUserVideos < ActiveRecord::Migration[5.1]
  def change
    add_column :user_videos, :file_uid, :string, index: true
  end
end
