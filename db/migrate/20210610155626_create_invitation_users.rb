class CreateInvitationUsers < ActiveRecord::Migration[6.0]
  def change
    create_table :invitation_users do |t|
      t.integer :invitation_id, null: false, index: true
      t.integer :user_id, null: false, index: true
      
      t.timestamps
    end
  end
end
