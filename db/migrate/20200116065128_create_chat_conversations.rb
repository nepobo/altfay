class CreateChatConversations < ActiveRecord::Migration[5.1]
  def change
    create_table :chat_conversations do |t|

      t.timestamps
    end
  end
end
