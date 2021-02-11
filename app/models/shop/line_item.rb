module Shop
  class LineItem < ApplicationRecord
    
    belongs_to :order, class_name: 'Shop::Order',
                       foreign_key: :order_id
    belongs_to :content, polymorphic: true 
    
    def total_price
      self.quantity * content.total_price
    end
    
  end  
end  