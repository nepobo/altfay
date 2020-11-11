class AddChatConversationIdToMeetings < ActiveRecord::Migration[5.1]
  def change
    add_column :meetings, :chat_conversation_id, :integer
  end
end
