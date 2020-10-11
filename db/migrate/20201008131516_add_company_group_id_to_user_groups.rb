class AddCompanyGroupIdToUserGroups < ActiveRecord::Migration[5.1]
  def change
    add_column :user_groups, :company_group_id, :integer
  end
end
