class AddDiscardedAtToChatConversationParticipants < ActiveRecord::Migration[5.1]
  def change
    add_column :chat_conversation_participants, :discarded_at, :datetime
    add_index :chat_conversation_participants, :discarded_at
  end
end
