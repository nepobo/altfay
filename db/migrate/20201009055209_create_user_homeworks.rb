class CreateUserHomeworks < ActiveRecord::Migration[5.1]
  def change
    create_table :user_homeworks do |t|
      t.bigint :user_id, null: false, index: true, foreign_key: true
      t.string  :title
      t.text :description
      
      t.timestamps
    end
  end
end
