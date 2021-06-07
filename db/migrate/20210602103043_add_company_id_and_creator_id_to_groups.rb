class AddCompanyIdAndCreatorIdToGroups < ActiveRecord::Migration[6.0]
  def change
    add_column :groups, :company_id, :integer
    add_index :groups, :company_id
  end
end
