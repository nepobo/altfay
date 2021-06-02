class AddRoleToGroupMembers < ActiveRecord::Migration[6.0]
  def change
    add_column :group_members, :role, :integer, null: false, default: 0
  end
end
