class AddFavouriteToChatConversationParticipants < ActiveRecord::Migration[5.1]
  def change
    add_column :chat_conversation_participants, :favorite, :boolean, default: false
  end
end
