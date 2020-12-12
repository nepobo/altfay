class AddSubjectIdToUserHomeworks < ActiveRecord::Migration[5.1]
  def change
    add_column :user_homeworks, :subject_id, :integer
  end
end
