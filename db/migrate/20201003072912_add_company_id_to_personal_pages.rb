class AddCompanyIdToPersonalPages < ActiveRecord::Migration[5.1]
  def change
    add_column :personal_pages, :company_id, :integer, index: true
  end
end
