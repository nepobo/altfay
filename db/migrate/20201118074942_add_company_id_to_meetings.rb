class AddCompanyIdToMeetings < ActiveRecord::Migration[5.1]
  def change
    add_column :meetings, :company_group_id, :integer, index: true
    #add_column :meetings, :company_id, :integer, index: true
  end
end
