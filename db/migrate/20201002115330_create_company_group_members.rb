class CreateCompanyGroupMembers < ActiveRecord::Migration[5.1]
  def change
    create_table :company_group_members do |t|
      t.integer "group_id", index: true
      t.integer "user_id", index: true
      t.timestamps
    end
  end
end
