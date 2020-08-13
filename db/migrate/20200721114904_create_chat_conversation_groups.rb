class CreateChatConversationGroups < ActiveRecord::Migration[5.1]
  def change
    create_table :chat_conversation_groups do |t|
      t.references :chat_conversation, foreign_key: true
      t.references :user_group, foreign_key: true

      t.timestamps
    end
    
    add_index :chat_conversation_groups,
      [:user_group_id, :chat_conversation_id],
      name: 'index_conversation_participants_on_group_id_and_conversation_id',
      unique: true
  end
end
