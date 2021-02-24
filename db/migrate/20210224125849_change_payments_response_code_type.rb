class ChangePaymentsResponseCodeType < ActiveRecord::Migration[5.1]
  def change
    change_column :shop_payments, :response_code, 'integer USING CAST(response_code AS integer)'
  end
end
