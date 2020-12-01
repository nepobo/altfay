class AddSupportToChatConversations < ActiveRecord::Migration[5.1]
  def change
    add_column :chat_conversations, :support, :boolean, default: false
  end
end
