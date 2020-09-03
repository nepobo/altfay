class CreateInvitations < ActiveRecord::Migration[5.1]
  def change
    create_table :invitations do |t|
      t.integer :tutor_id
      t.integer :user_id
      t.string :phone, limit: 32
      t.string :phone_e164, limit: 32
      t.string :key, limit: 40
      t.datetime :approved_at
      t.timestamps
    end
    add_index :invitations, :key, length: 6
  end
end
