class AddDiscardedAtToUserFiles < ActiveRecord::Migration[5.1]
  def change
    add_column :user_files, :discarded_at, :datetime
    add_index :user_files, :discarded_at
    add_column :user_videos, :discarded_at, :datetime
    add_index :user_videos, :discarded_at
    add_column :user_documents, :discarded_at, :datetime
    add_index :user_documents, :discarded_at
  end
end
