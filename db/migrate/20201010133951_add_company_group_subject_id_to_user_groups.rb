class AddCompanyGroupSubjectIdToUserGroups < ActiveRecord::Migration[5.1]
  def change
    add_column :user_groups, :company_group_subject_id, :bigint
  end
end
