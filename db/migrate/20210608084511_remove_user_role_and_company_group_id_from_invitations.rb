class RemoveUserRoleAndCompanyGroupIdFromInvitations < ActiveRecord::Migration[6.0]
  def change
    remove_column :invitations, :user_role
    remove_column :invitations, :company_group_id
  end
end
