class CreateChatMessageAttachments < ActiveRecord::Migration[5.1]
  def change
    create_table :chat_message_attachments do |t|
      t.bigint :chat_message_id, null: false, index: true
      t.bigint :attachment_id
      t.string :attachment_type
      t.timestamps
    end
    
    add_index :chat_message_attachments , [:attachment_type, :attachment_id], 
                            name: 'chat_message_attachments_index_on_attachment_type_and_id'
  end
end
