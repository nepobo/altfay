class DropCompanyGroupSubjects < ActiveRecord::Migration[6.0]
  def change
    drop_table :company_group_subjects
    remove_column :groups, :company_group_subject_id
  end
end
