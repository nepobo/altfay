class AddExpiresAtToInvitations < ActiveRecord::Migration[6.0]
  def change
    add_column :invitations, :expires_at, :datetime
  end
end
