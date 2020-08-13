class RemoveNotNullConstraintForChatMessageBody < ActiveRecord::Migration[5.1]
  def change
    change_column :chat_messages, :body, :text, null: true
  end
end
