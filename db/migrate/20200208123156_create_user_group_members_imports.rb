class CreateUserGroupMembersImports < ActiveRecord::Migration[5.1]
  def change
    create_table :user_group_members_imports do |t|
      t.integer :group_id
      t.string :file
      t.timestamps
    end
  end
end
