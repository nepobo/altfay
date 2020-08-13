class AddUnreadMessagesSizeToConversationParticipants < ActiveRecord::Migration[5.1]
  def change
    add_column :chat_conversation_participants, :online, :boolean, default: false
    add_column :chat_conversation_participants, :unread_messages_size, :integer, default: 0
  end
end
