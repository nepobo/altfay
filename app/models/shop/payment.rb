module Shop
  class Payment < ApplicationRecord
    belongs_to :order, class_name: 'Shop::Order',
                       foreign_key: :order_id
                       
    validates :response_code, presence: true
    
    scope :successful, -> { where(response_code: 1) }
    scope :failed, -> { where.not(response_code: 1) }
    
    after_create :process_order
    
    private 
    
    def process_order
      return if order.completed?
      return unless self.response_code == 1
      
      order.generate_license && order.completed!
    end                  
  end
end  