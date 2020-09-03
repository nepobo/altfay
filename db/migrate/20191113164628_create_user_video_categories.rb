class CreateUserVideoCategories < ActiveRecord::Migration[5.1]
  def change
    create_table :user_video_categories do |t|
      t.integer :user_id, index: true
      t.string :title
      t.timestamps
    end
  end
end
