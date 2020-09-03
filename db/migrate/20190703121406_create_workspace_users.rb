class CreateWorkspaceUsers < ActiveRecord::Migration[5.1]
  def change
    create_table :workspace_users do |t|
      t.integer :tutor_id
      t.integer :user_id
      t.timestamps
    end
  end
end
