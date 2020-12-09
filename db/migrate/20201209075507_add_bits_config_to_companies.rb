class AddBitsConfigToCompanies < ActiveRecord::Migration[5.1]
  def change
    add_column :companies, :bbb_config, :integer, default: 0, null: false
    add_column :companies, :global_config, :integer, default: 0, null: false
  end
end
