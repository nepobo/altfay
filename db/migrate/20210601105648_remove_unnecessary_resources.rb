class RemoveUnnecessaryResources < ActiveRecord::Migration[6.0]
  def change
    drop_table :user_document_categories
    drop_table :user_video_categories
    drop_table :user_articles
    drop_table :user_folder_files
  end
end
