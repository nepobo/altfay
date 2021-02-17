class AddReasonCodeToShopPayments < ActiveRecord::Migration[5.1]
  def change
    remove_column :shop_payments, :state
    remove_column :shop_payments, :amount
    add_column :shop_payments, :reason_code, :integer
    add_column :shop_payments, :reason_code_description, :text
  end
end
