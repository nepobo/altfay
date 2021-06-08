class AddEmailToInvitations < ActiveRecord::Migration[6.0]
  def change
    add_column :invitations, :email, :string
  end
end
