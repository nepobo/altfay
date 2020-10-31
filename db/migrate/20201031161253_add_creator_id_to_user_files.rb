class AddCreatorIdToUserFiles < ActiveRecord::Migration[5.1]
  def change
    add_column :user_files, :creator_id, :bigint
    add_column :user_folders, :chat_conversation_id, :bigint
    add_column :user_folders, :conversation_folder, :boolean, default: false
  end
end
