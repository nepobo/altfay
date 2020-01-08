class CreateUserGroupContents < ActiveRecord::Migration[5.1]
  def change
    create_table :user_group_contents do |t|
      t.integer  :group_id
      t.bigint  :contentable_id
      t.string   :contentable_type
      t.timestamps
    end
    
    add_index :user_group_contents, [:contentable_type, :contentable_id], 
                                    name: 'user_group_content_index'
  end
end
