class PopulateUserVideosFreeColumn < ActiveRecord::Migration[5.1]
  def change
    free_videos = User::Video.where(access_level: 0)
    free_videos.update_all(is_free: true)
    free_documents = User::Document.where(access_level: 0) 
    free_documents.update_all(is_free: true)
  end
end
