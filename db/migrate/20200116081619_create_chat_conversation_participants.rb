class CreateChatConversationParticipants < ActiveRecord::Migration[5.1]
  def change
    create_table :chat_conversation_participants do |t|
      t.references :chat_conversation, foreign_key: true
      t.references :user, foreign_key: true

      t.timestamps
    end
  end
end
