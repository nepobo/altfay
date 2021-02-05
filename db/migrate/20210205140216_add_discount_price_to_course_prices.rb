class AddDiscountPriceToCoursePrices < ActiveRecord::Migration[5.1]
  def change
    rename_column :course_prices, :amount, :price
    change_column_default :course_prices, :price, 0
    add_column :course_prices, :discount_price, :decimal, 
                                                precision: 10, 
                                                scale: 2,
                                                default: 0
  end
end
