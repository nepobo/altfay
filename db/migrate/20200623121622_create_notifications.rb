class CreateNotifications < ActiveRecord::Migration[5.1]
  def change
    create_table :notifications do |t|
      t.integer :user_id, null: false, index: true
      t.references :notificatable, polymorphic: true
      t.boolean :is_read, default: false
      t.timestamps
    end
  end
end
