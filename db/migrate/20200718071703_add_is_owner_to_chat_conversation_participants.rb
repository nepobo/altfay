class AddIsOwnerToChatConversationParticipants < ActiveRecord::Migration[5.1]
  def change
    add_column :chat_conversation_participants, :is_owner, :boolean, default: false
  end
end
