class CreateUserHomeworkGroups < ActiveRecord::Migration[5.1]
  def change
    create_table :user_homework_groups do |t|
      t.bigint :group_id, null: false, foreign_key: true
      t.bigint :homework_id, null: false, foreign_key: true
    end
  end
end
