class AddColumnInvitationTypeToInvitations < ActiveRecord::Migration[5.1]
  def change
    add_column :invitations, :mode, :integer, default: 0
    add_index :invitations, :mode
  end
end
