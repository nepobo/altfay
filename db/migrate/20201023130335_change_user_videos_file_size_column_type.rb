class ChangeUserVideosFileSizeColumnType < ActiveRecord::Migration[5.1]
  def change
    change_column :user_videos, :file_size, :bigint
    change_column :user_documents, :file_size, :bigint
  end
end
