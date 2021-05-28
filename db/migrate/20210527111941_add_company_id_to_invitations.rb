class AddCompanyIdToInvitations < ActiveRecord::Migration[6.0]
  def change
    add_column :invitations, :company_id, :integer
    add_column :invitations, :user_role, :string
  end
end
