class AddCompanyTypeToCompanies < ActiveRecord::Migration[5.1]
  def change
    add_column :companies, :company_type, :integer, default: 0
  end
end
