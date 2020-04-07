class CreateCompanySubscriptions < ActiveRecord::Migration[5.1]
  def change
    create_table :company_subscriptions do |t|
      t.integer :company_id, null: false
      t.integer :user_id, null: false
      t.timestamps
    end
    add_index :company_subscriptions, :company_id
    add_index :company_subscriptions, :user_id
  end
end
