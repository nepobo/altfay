class RenameWorkspaceUserTable < ActiveRecord::Migration[5.1]
  def change
    rename_table :workspace_users, :subscriptions
  end
end
