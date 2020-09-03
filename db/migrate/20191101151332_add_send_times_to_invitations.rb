class AddSendTimesToInvitations < ActiveRecord::Migration[5.1]
  def change
    add_column :invitations, :sent_times, :integer, default: 0
  end
end
