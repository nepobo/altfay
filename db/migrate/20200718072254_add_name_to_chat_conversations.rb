class AddNameToChatConversations < ActiveRecord::Migration[5.1]
  def change
    add_column :chat_conversations, :name, :string
  end
end
