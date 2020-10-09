class CreateUserHomeworkAttachments < ActiveRecord::Migration[5.1]
  def change
    create_table :user_homework_attachments do |t|
      t.bigint :homework_id, null: false, index: true
      t.bigint :attachable_id, null: false
      t.string :attachable_type, null: false
      t.timestamps
    end
    add_index :user_homework_attachments, 
              [:attachable_id, :attachable_type],
              name: 'index_user_hw_att_on_attachable_id_and_attachable_type'
  end
end
