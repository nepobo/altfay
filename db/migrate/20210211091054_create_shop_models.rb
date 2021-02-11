class CreateShopModels < ActiveRecord::Migration[5.1]
  def change
    
    create_table :shop_orders do |t|
      t.string :number, limit: 32
      t.integer :state, default: 0, null: false
      t.integer :user_id
      t.string :email
      t.datetime :completed_at
      t.timestamps
    end
    
    create_table :shop_line_items do |t|
      t.integer :quantity, default: 1
      t.integer :content_id
      t.string  :content_type
      t.integer :order_id, null: false
      t.timestamps
    end
    add_index :shop_line_items, [:content_id, :content_type]
    
    create_table :shop_payments do |t|
      t.decimal :amount, precision: 10, scale: 2, default: 0.0, null: false
      t.integer :order_id
      t.integer :state, default: 0, null: false
      t.string  :response_code
      t.timestamps
    end  
    
  end
end
