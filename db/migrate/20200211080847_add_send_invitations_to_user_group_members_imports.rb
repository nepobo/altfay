class AddSendInvitationsToUserGroupMembersImports < ActiveRecord::Migration[5.1]
  def change
    add_column :user_group_members_imports, :send_invitation, :boolean, default: false
  end
end
