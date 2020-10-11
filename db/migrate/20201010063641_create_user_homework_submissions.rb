class CreateUserHomeworkSubmissions < ActiveRecord::Migration[5.1]
  def change
    create_table :user_homework_submissions do |t|
      t.bigint :user_id, null: false, foreign_key: true
      t.bigint :homework_id, null: false, foreign_key: true
      t.json :attachments
      t.integer :status, default: 0
      t.text :comment
      t.text :description
      
      t.timestamps
    end
  end
end
