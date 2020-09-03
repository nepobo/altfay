class AddGroupIdToInvitations < ActiveRecord::Migration[5.1]
  def change
    add_column :invitations, :group_id, :integer
  end
end
