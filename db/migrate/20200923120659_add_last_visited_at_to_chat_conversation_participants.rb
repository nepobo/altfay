class AddLastVisitedAtToChatConversationParticipants < ActiveRecord::Migration[5.1]
  def change
    add_column :chat_conversation_participants, :last_visited_at, :datetime
  end
end
