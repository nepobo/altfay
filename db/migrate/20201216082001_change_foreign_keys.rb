class ChangeForeignKeys < ActiveRecord::Migration[5.1]
  def up
    remove_foreign_key :chat_conversation_participants, :chat_conversations
    add_foreign_key :chat_conversation_participants, 
                    :chat_conversations, 
                    on_delete: :cascade
  end

  def down
    remove_foreign_key :chat_conversation_participants, :chat_conversations
    add_foreign_key :chat_conversation_participants, :chat_conversations
  end
end
