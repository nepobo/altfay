class AddConvoModeToChatConversations < ActiveRecord::Migration[5.1]
  def change
    add_column :chat_conversations, :convo_mode, :integer, default: 0
    add_index :chat_conversations, :convo_mode
  end
end
