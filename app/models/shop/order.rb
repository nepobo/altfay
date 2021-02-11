require 'number_generator'

module Shop
  class Order < ApplicationRecord
    extend FriendlyId
    friendly_id :number, slug_column: :number, use: :slugged
    
    include NumberGenerator.new(prefix: 'R')
    
    enum state: { cart: 0, checkout: 1, completed: 2 }
    
    belongs_to :user, required: false
    has_many :line_items, class_name: 'Shop::LineItem',
                          foreign_key: :order_id,
                          dependent: :destroy
    has_many :payments, class_name: 'Shop::Payment',
                        foreign_key: :order_id,
                        dependent: :destroy 
                        
    validates :number, presence: true,
                       length: { maximum: 32, allow_blank: true }, 
                       uniqueness: { allow_blank: true }                                         
    
    def courses
      line_items.where(content_type: 'Course::Entity').map(&:content)
    end  
    
    def total
      sum = 0
      line_items.each do |line_item|
        sum+= line_item.total_price
      end
      sum
    end
    
  end
end    